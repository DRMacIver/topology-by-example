/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphBasic
public import Mathlib.Topology.DiscreteSubset

/-!
# Clopen stars and the vertex subspace

The finite bound for one pair of vertices allows a star at either
vertex to miss every star at the other.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} (A : Data V)

/-- The set of all vertices. -/
def vertices : Set A.Space := range vertex

@[simp] theorem vertex_mem_vertices (x : V) : vertex x ∈ A.vertices :=
  mem_range_self _

@[simp] theorem edge_notMem_vertices (e : A.Edge) : edge e ∉ A.vertices := by
  simp [vertices]

theorem isClosed_vertices : IsClosed A.vertices := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact fun x hx ↦ (hx (A.vertex_mem_vertices x)).elim

theorem isDiscrete_vertices : IsDiscrete A.vertices := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨x, rfl⟩
  refine ⟨_, A.isOpen_star x 0, ?_⟩
  ext p
  cases p <;> simp

/-- Every vertex subfamily is closed. -/
theorem isClosed_vertex_image (S : Set V) :
    IsClosed ((vertex : V → A.Space) '' S) :=
  isClosed_of_subset_discrete_closed (image_subset_range _ _) A.isDiscrete_vertices
    A.isClosed_vertices

/-- Each directed pair has a common finite bound on both levels. -/
theorem bounded (x y : V) :
    ∃ n : ℕ, ∀ e : A.Edge, e.left = x → e.right = y → e.level ≤ n := by
  obtain ⟨n, hn⟩ := ((A.finite x y).image (fun p ↦ max p.1 p.2)).bddAbove
  refine ⟨n, fun e hx hy ↦ hn ⟨(e.l, e.r), ?_, rfl⟩⟩
  simpa only [hx, hy] using e.ok

/-- A late enough star at one of two distinct vertices misses every star at the other. -/
theorem avoid {x y : V} (h : x ≠ y) :
    ∃ k, ∀ m, Disjoint (A.star x k) (A.star y m) := by
  obtain ⟨n, hn⟩ := A.bounded x y
  obtain ⟨l, hl⟩ := A.bounded y x
  refine ⟨max n l + 1, fun m ↦ disjoint_left.mpr ?_⟩
  rintro (z | e) hx hy
  · exact h ((vertex_mem_star.mp hx).symm.trans (vertex_mem_star.mp hy))
  apply Nat.not_succ_le_self (max n l) ((Edge.le_level (edge_mem_star.mp hx)).trans ?_)
  rcases Edge.ends h (edge_mem_star.mp hx) (edge_mem_star.mp hy) with a | a
  · exact (hn e a.1 a.2.1).trans (le_max_left _ _)
  exact (hl e a.1 a.2.1).trans (le_max_right _ _)

theorem isClopen_star (x : V) (k : ℕ) : IsClopen (A.star x k) := by
  refine ⟨?_, A.isOpen_star x k⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  intro y hy
  obtain ⟨m, hm⟩ := A.avoid (mt vertex_mem_star.mpr hy)
  exact ⟨m, disjoint_left.mp (hm k)⟩

instance : T1Space A.Space where
  t1 p := by
    cases p with
    | vertex x =>
      exact isClosed_of_subset_discrete_closed
        (singleton_subset_iff.mpr (A.vertex_mem_vertices x)) A.isDiscrete_vertices
        A.isClosed_vertices
    | edge e =>
      rw [← isOpen_compl_iff, isOpen_iff]
      refine fun x _ ↦ ⟨e.level + 1, fun p hp he ↦ ?_⟩
      rw [mem_singleton_iff.mp he] at hp
      exact Nat.not_succ_le_self _ (Edge.le_level (edge_mem_star.mp hp))

instance : ZeroDimensionalSpace A.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro p W hp hw
  cases p with
  | vertex x =>
    obtain ⟨k, hk⟩ := star_of_open hw hp
    exact ⟨_, A.isClopen_star x k, vertex_mem_star.mpr rfl, hk⟩
  | edge e =>
    exact ⟨_, ⟨isClosed_singleton, A.isOpen_edge e⟩, rfl, singleton_subset_iff.mpr hp⟩

theorem t2 : T2Space A.Space := by infer_instance

end TopologyByExample.MooreGraphs.Data
