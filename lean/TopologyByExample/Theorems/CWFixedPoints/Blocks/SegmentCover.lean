/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Markers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Open segments belong to at most one block

The frontier cuts force a block meeting an open segment to contain
the entire closed segment. Two blocks sharing one would have a common
accessible interval, so their intersection consists of markers only.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Cells X} {B D : Set C.H}

namespace Segment

variable (a : C.Segment)

/-- The open segment is covered by the given family of high cells. -/
def covered (B : Set C.H) : Prop := a.zone ⊆ C.body B

/-- The segment has no covering block. -/
def free : Prop := ∀ B ∈ C.blocks, ¬ a.covered B

theorem covered_iff : a.covered B ↔ a.gap.region ⊆ C.low.edge a.edge ⁻¹' C.body B := by
  rw [covered, a.zone_eq, image_subset_iff]

theorem dichotomy (hb : B ∈ C.blocks) : a.covered B ∨ Disjoint a.zone (C.body B) := by
  rw [a.covered_iff, a.zone_eq, disjoint_image_left]
  exact a.gap.dichotomy ((C.compact_body _).isClosed.preimage (C.low.edge _).continuous)
    (C.cut hb _)

theorem covered_of_mem (hb : B ∈ C.blocks) {x : X} (hx : x ∈ a.zone) (hy : x ∈ C.body B) :
    a.covered B :=
  (a.dichotomy hb).resolve_right fun hd ↦ disjoint_left.mp hd hx hy

theorem closed_subset (h : a.covered B) : a.closed ⊆ C.base B := by
  have hs : Ioo (0 : ℝ) 1 ⊆ a.arc ⁻¹' C.body B := image_subset_iff.mp h
  have hc : (I : Set ℝ) ⊆ a.arc ⁻¹' C.body B := by
    rw [show (I : Set ℝ) = closure (Ioo (0 : ℝ) 1) from (closure_Ioo zero_ne_one).symm]
    exact closure_minimal hs ((C.compact_body _).isClosed.preimage a.arc.continuous)
  exact fun _ hx ↦ C.low_base (a.in_graph hx) (image_subset_iff.mpr hc hx)

theorem unique (hb : B ∈ C.blocks) (hd : D ∈ C.blocks)
    (h : a.covered B) (h' : a.covered D) : B = D :=
  C.same_of_interval a.edge hb hd isOpen_Ioo (nonempty_Ioo.mpr a.gap.lt) a.gap.subset
    (a.covered_iff.mp h) (a.covered_iff.mp h')

theorem free_away (h : a.free) (hb : B ∈ C.blocks) :
    Disjoint a.zone (C.body B) :=
  (a.dichotomy hb).resolve_left (h _ hb)

end Segment

variable (C)

theorem body_inter (hb : B ∈ C.blocks) (hd : D ∈ C.blocks) (hne : B ≠ D) :
    C.body B ∩ C.body D ⊆ C.markers := by
  intro x hx
  rcases C.segment_cover (C.off_graph hb hd hne hx) with h | ⟨a, ha⟩
  · exact h
  exact (hne (a.unique hb hd (a.covered_of_mem hb ha hx.1)
    (a.covered_of_mem hd ha hx.2))).elim

assert_standard_axioms body_inter

end TopologyByExample.FixedPointIndex.Cells
