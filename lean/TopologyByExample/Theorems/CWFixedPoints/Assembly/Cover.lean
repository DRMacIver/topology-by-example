/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Assembly.BlockTower
public import TopologyByExample.Theorems.CWFixedPoints.Assembly.SingleEdge
public import TopologyByExample.Theorems.CWHSpaceCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Passing from blocks to the entire space

Cover a finite cellular space by the blocks of high cells, the
remaining closed edge segments and single points. Distinct pieces
meet only in a finite set of markers. A compact connected CW H-space
with Euler characteristic zero and the fixed point property would have
a piece with both properties, which the individual calculations exclude.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] (C : Cells X)

/-- Indices for the finite cover. -/
abbrev Region := C.blocks ⊕ {a : C.Segment // a.free} ⊕ C.markers

theorem finite_region : Finite C.Region := by
  have := C.finite_blocks.to_subtype
  have := C.finite_markers.to_subtype
  unfold Region
  infer_instance

/-- The closed sets in the cover. -/
def region : C.Region → Set X
  | .inl b => C.body b.val
  | .inr (.inl a) => a.val.closed
  | .inr (.inr m) => {m.val}

theorem closed_region : ∀ i, IsClosed (C.region i)
  | .inl b => (C.compact_body b.val).isClosed
  | .inr (.inl a) => a.val.compact.isClosed
  | .inr (.inr _) => isClosed_singleton

theorem pathConnected_region : ∀ i, IsPathConnected (C.region i)
  | .inl b => C.pathConnected_body b.property
  | .inr (.inl a) => a.val.pathConnected
  | .inr (.inr m) => isPathConnected_singleton m.val

theorem cw_region : ∀ i, CWComplexSpace (C.region i)
  | .inl b => C.cw_body b.property
  | .inr (.inl a) => a.val.cw
  | .inr (.inr m) => cw_point m.val

theorem motion_region : ∀ i, EulerCharacteristicZeroSpace (C.region i) →
    ¬ FixedPointProperty (C.region i)
  | .inl b => C.motion_body b.property
  | .inr (.inl a) => a.val.motion
  | .inr (.inr m) => fun h ↦ (point_nonzero m.val h).elim

theorem region_cover : ⋃ i, C.region i = univ := by
  apply eq_univ_of_forall
  intro x
  apply mem_iUnion.mpr
  rcases C.cover x with h | ⟨i, hi⟩
  · rcases C.segment_cover (Or.inl h) with hm | ⟨a, ha⟩
    · exact ⟨.inr (.inr ⟨x, hm⟩), rfl⟩
    by_cases hf : a.free
    · exact ⟨.inr (.inl ⟨a, hf⟩), a.zone_subset ha⟩
    unfold Segment.free at hf
    push Not at hf
    obtain ⟨B, hb, hc⟩ := hf
    exact ⟨.inl ⟨B, hb⟩, hc ha⟩
  exact ⟨.inl ⟨C.block i, mem_range_self i⟩,
    C.whole_subset (show i ∈ C.block i from Relation.EqvGen.refl _) ((C.disk i).cell_subset hi)⟩

theorem region_inter : Pairwise fun i j ↦ (C.region i ∩ C.region j).Finite := by
  have h (x : X) (m : C.markers) (hx : x ∈ ({m.val} : Set X)) : x ∈ C.markers :=
    (mem_singleton_iff.mp hx).symm ▸ m.property
  have ha (b : C.blocks) (a : {a : C.Segment // a.free}) {x : X}
      (hb : x ∈ C.body b.val) (he : x ∈ a.val.closed) : x ∈ C.markers :=
    (a.val.cases he).resolve_left fun hz ↦
      disjoint_left.mp (a.val.free_away a.property b.property) hz hb
  intro i j hij
  refine C.finite_markers.subset ?_
  rintro x ⟨hx, hy⟩
  rcases i with b | a | m <;> rcases j with c | d | p
  · exact C.body_inter b.property c.property
      (Subtype.val_injective.ne fun e ↦ hij (e ▸ rfl)) ⟨hx, hy⟩
  · exact ha b d hx hy
  · exact h x p hy
  · exact ha c a hy hx
  · have hne : a.val ≠ d.val := Subtype.val_injective.ne fun e ↦ hij (e ▸ rfl)
    by_contra hn
    exact disjoint_left.mp (Segment.separate hne)
      ((a.val.cases hx).resolve_right hn) ((d.val.cases hy).resolve_right hn)
  · exact h x p hy
  · exact h x m hx
  · exact h x m hx
  exact h x m hx

include C in
theorem motion [CompactSpace X] [ConnectedSpace X] [CWComplexSpace X]
    (hH : AdmitsHSpaceStructure X) (hχ : EulerCharacteristicZeroSpace X) :
    ¬ FixedPointProperty X := by
  have := C.finite_region
  intro hf
  obtain ⟨i, hi, he⟩ := CWComplexes.hSpace_cover hH hχ C.region C.closed_region
    C.pathConnected_region C.cw_region C.region_cover C.region_inter hf
  exact C.motion_region i hi he

assert_standard_axioms motion

end TopologyByExample.FixedPointIndex.Cells
