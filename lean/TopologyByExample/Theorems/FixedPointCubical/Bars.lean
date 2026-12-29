/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Tiling
import Mathlib.Tactic.Linarith

/-!
# Realization of the active edges

Membership is read off the local model at the starting point. Interior
points lie on a unique marked edge, and any vertex on the edge is an
endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

theorem rail_dir (a i) (hh : 0 < h) (ht : 0 < t) :
    dir a (rail a h i t) = ray i true := by
  funext j
  by_cases hj : j = i
  · subst j
    simp [dir, mul_pos ht hh]
  rw [ray_other hj]
  exact dir_eq.mpr (rail_other _ _ _ hj).symm

namespace Tiling

variable (A : Tiling S h) {e d : A.E} {v : A.N}

/-- Parametrization in the positive direction. -/
abbrev path (e : A.E) := rail (A.pt (A.foot e)) h (A.axis e)

/-- The realized closed edge. -/
def bar (e : A.E) := segment ℝ (A.pt (A.foot e)) (A.pt (A.head e))

theorem path_one (e : A.E) : A.path e 1 = A.pt (A.head e) := by
  rw [path, rail_one, A.head_eq]

theorem bar_eq (e : A.E) : A.bar e = A.path e '' Icc 0 1 := by
  rw [bar, segment_eq_image', A.head_eq, add_sub_cancel_left]
  rfl

theorem bar_compact (e : A.E) : IsCompact (A.bar e) := by
  rw [A.bar_eq]
  exact isCompact_Icc.image (rail_continuous _ _ _)

theorem bar_left (e : A.E) : A.pt (A.foot e) ∈ A.bar e := left_mem_segment ..

theorem bar_right (e : A.E) : A.pt (A.head e) ∈ A.bar e := right_mem_segment ..

theorem bar_dist (hx : x ∈ A.bar e) : dist (A.pt (A.foot e)) x ≤ h := by
  rw [A.bar_eq] at hx
  obtain ⟨t, ht, rfl⟩ := hx
  exact rail_dist _ _ A.pos ht

theorem bar_subset (e : A.E) : A.bar e ⊆ S := by
  rw [A.bar_eq]
  rintro _ ⟨t, ⟨ht, ht'⟩, rfl⟩
  rcases ht.eq_or_lt with rfl | ht
  · rw [path, rail_zero]
    exact A.mem _
  rcases ht'.eq_or_lt with rfl | ht'
  · rw [A.path_one]
    exact A.mem _
  have hd : dist e.val.2.val (A.path e t) < h := rail_lt _ _ A.pos ⟨ht.le, ht'⟩
  apply (A.carried.eval hd).mp
  change figure id S _ (dir (A.pt (A.foot e)) (A.path e t))
  unfold path
  rw [rail_dir _ _ A.pos ht]
  exact A.layout.edge_iff.mp e.property

theorem vertex_bar (hx : A.pt v ∈ A.bar e) : v = A.foot e ∨ v = A.head e := by
  rw [A.bar_eq] at hx
  obtain ⟨t, ht, he⟩ := hx
  have hl : Lattice h (A.path e t) := he.symm ▸ A.lattice v
  rcases rail_lattice (A.lattice _) A.pos ht hl with rfl | rfl
  · rw [path, rail_zero] at he
    exact .inl (A.pt_inj he.symm)
  rw [A.path_one] at he
  exact .inr (A.pt_inj he.symm)

theorem bar_unique (ht : t ∈ Ioo (0 : ℝ) 1) (he : A.path e t ∈ A.bar d) : e = d := by
  rw [A.bar_eq] at he
  obtain ⟨u, hu, he⟩ := he
  obtain ⟨hi, hv⟩ := rail_unique (A.lattice _) (A.lattice _) A.pos ht hu he.symm
  exact Subtype.ext (Prod.ext hi (Subtype.ext hv))

theorem bar_meet (hx : x ∈ A.bar e) (hy : x ∈ A.bar d) (hne : e ≠ d) :
    x = A.pt (A.foot e) ∨ x = A.pt (A.head e) := by
  rw [A.bar_eq] at hx
  obtain ⟨t, ⟨ht, ht'⟩, rfl⟩ := hx
  rcases ht.eq_or_lt with rfl | ht
  · exact .inl (rail_zero ..)
  rcases ht'.eq_or_lt with rfl | ht'
  · exact .inr (A.path_one e)
  exact (hne (A.bar_unique ⟨ht, ht'⟩ hy)).elim

/-- The geometric union of a family of edges. -/
def graph (C : Set A.E) := ⋃ e ∈ C, A.bar e

theorem graph_compact (C : Set A.E) : IsCompact (A.graph C) := by
  have := A.finite
  exact (toFinite C).isCompact_biUnion fun e _ ↦ A.bar_compact e

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
