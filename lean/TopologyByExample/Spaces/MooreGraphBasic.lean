/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Graph spaces with two levels on each edge

The finite matrices of LaBerge and Landver can be used without downward
closure. Keep one isolated point for each entry. The stars at an endpoint
use its own level, which may differ from the level at the other endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set

/-- A finite set of pairs of levels for each ordered pair of distinct vertices. -/
structure Data (V : Type) where
  /-- Levels at the two ends. -/
  pairs : V → V → Set (ℕ × ℕ)
  /-- Only finitely many parallel edges. -/
  finite (x y : V) : (pairs x y).Finite
  /-- No loops. -/
  no_loops (x : V) : pairs x x = ∅

namespace Data

variable {V : Type} (A : Data V)

/-- An edge labelled at its two endpoints. -/
structure Edge where
  /-- Starting vertex. -/
  left : V
  /-- Ending vertex. -/
  right : V
  /-- Level at the starting vertex. -/
  l : ℕ
  /-- Level at the ending vertex. -/
  r : ℕ
  /-- The matrix contains this edge. -/
  ok : (l, r) ∈ A.pairs left right

/-- Vertices together with the isolated points representing edges. -/
inductive Space
  | vertex : V → Space
  | edge : A.Edge → Space

open Space

variable {A}

theorem Edge.ne (e : A.Edge) : e.left ≠ e.right := by
  intro h
  have he := e.ok
  rw [h, A.no_loops] at he
  exact he

/-- The larger of the two levels on an edge. -/
def Edge.level (e : A.Edge) : ℕ := max e.l e.r

/-- The vertex is an endpoint at level at least the threshold. -/
def Edge.touches (e : A.Edge) (x : V) (k : ℕ) : Prop :=
  (e.left = x ∧ k ≤ e.l) ∨ (e.right = x ∧ k ≤ e.r)

theorem Edge.le_level {e : A.Edge} {x : V} {k : ℕ} (h : e.touches x k) :
    k ≤ e.level := by
  rcases h with h | h
  · exact h.2.trans (le_max_left _ _)
  exact h.2.trans (le_max_right _ _)

/-- An edge incident at two different vertices joins them in one of the two orders. -/
theorem Edge.ends {e : A.Edge} {x y : V} {k m : ℕ} (h : x ≠ y)
    (hx : e.touches x k) (hy : e.touches y m) :
    (e.left = x ∧ e.right = y ∧ k ≤ e.l ∧ m ≤ e.r) ∨
      (e.left = y ∧ e.right = x ∧ m ≤ e.l ∧ k ≤ e.r) := by
  rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> rcases hy with ⟨c, d⟩ | ⟨c, d⟩
  · exact (h (a.symm.trans c)).elim
  · exact Or.inl ⟨a, c, b, d⟩
  · exact Or.inr ⟨c, a, d, b⟩
  exact (h (a.symm.trans c)).elim

variable (A)

/-- A vertex and all incident edges reaching the given threshold there. -/
def star (x : V) (k : ℕ) : Set A.Space :=
  {p | match p with
    | vertex y => y = x
    | edge e => e.touches x k}

variable {A} {x y : V} {k m : ℕ}

@[simp] theorem vertex_mem_star :
    vertex y ∈ A.star x k ↔ y = x := Iff.rfl

@[simp] theorem edge_mem_star {e : A.Edge} :
    edge e ∈ A.star x k ↔ e.touches x k := Iff.rfl

theorem star_anti (h : k ≤ m) : A.star x m ⊆ A.star x k := by
  rintro (y | e) hp
  · exact vertex_mem_star.mpr (vertex_mem_star.mp hp)
  rcases edge_mem_star.mp hp with ⟨a, b⟩ | ⟨a, b⟩
  · exact edge_mem_star.mpr (.inl ⟨a, h.trans b⟩)
  exact edge_mem_star.mpr (.inr ⟨a, h.trans b⟩)

instance : TopologicalSpace A.Space where
  IsOpen U := ∀ x, vertex x ∈ U → ∃ k, A.star x k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h g x hx := by
    obtain ⟨k, hk⟩ := h x hx.1
    obtain ⟨m, hm⟩ := g x hx.2
    exact ⟨max k m, subset_inter ((star_anti (le_max_left _ _)).trans hk)
      ((star_anti (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨W, hw, hp⟩ := hx
    obtain ⟨k, hk⟩ := h W hw x hp
    exact ⟨k, hk.trans (subset_sUnion_of_mem hw)⟩

theorem isOpen_iff {U : Set A.Space} :
    IsOpen U ↔ ∀ x, vertex x ∈ U → ∃ k, A.star x k ⊆ U := Iff.rfl

theorem star_of_open {U : Set A.Space} (hu : IsOpen U) (h : vertex x ∈ U) :
    ∃ k, A.star x k ⊆ U :=
  isOpen_iff.mp hu x h

variable (A)

theorem isOpen_edge (e : A.Edge) : IsOpen ({edge e} : Set A.Space) := by
  simp [isOpen_iff]

theorem isOpen_star (x : V) (k : ℕ) : IsOpen (A.star x k) := by
  refine isOpen_iff.mpr fun y hy ↦ ?_
  obtain rfl := vertex_mem_star.mp hy
  exact ⟨k, Subset.rfl⟩

end Data

end TopologyByExample.MooreGraphs
