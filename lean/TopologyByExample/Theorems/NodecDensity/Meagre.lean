/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensity.Bounding
public import TopologyByExample.Theorems.NodecDensity.Tests

/-!
# Small sets in a separable Hausdorff space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [SeparableSpace X] [T2Space X] {A : Set X}

/-- In a separable Hausdorff space, every set smaller than the
bounding number is meagre apart from its isolated ambient points. -/
theorem meagre (hc : #A < Cardinal.lift.{u} boundingNumber)
    (hp : ∀ x ∈ A, ¬ IsOpen ({x} : Set X)) : IsMeagre A := by
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isNowhereDense_empty.isMeagre
  have : Nonempty X := ⟨x⟩
  obtain ⟨p, hd⟩ := exists_dense_seq X
  obtain ⟨U, hu, hs⟩ := shrink p hd
  let R := ⋃ i, (⋂ j, U i j) \ {p i}
  have hr : IsMeagre R := isMeagre_iUnion fun i ↦ (hs i).isMeagre
  have hd' : IsMeagre (A ∩ range p) := by
    have hh := (countable_range p).mono (inter_subset_right (s := A))
    have h (z : X) (hz : z ∈ A ∩ range p) : IsMeagre ({z} : Set X) :=
      (isClosed_isNowhereDense_iff_compl.mpr ⟨isClosed_singleton.isOpen_compl,
        dense_compl_singleton_iff_not_open.mpr (hp z hz.1)⟩).2.isMeagre
    exact (isMeagre_biUnion hh h).mono fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, rfl⟩
  let E := A \ (R ∪ (A ∩ range p))
  have he : IsMeagre E := by
    refine avoid p hd U hu ?_ ((mk_le_mk_of_subset sdiff_subset).trans_lt hc)
    intro z hz i
    by_contra! h
    apply hz.2
    by_cases ha : z = p i
    · exact .inr ⟨hz.1, i, ha.symm⟩
    exact .inl (mem_iUnion.mpr ⟨i, mem_iInter.mpr h, ha⟩)
  exact (he.union (hr.union hd')).mono fun z hz ↦
    or_iff_not_imp_right.mpr fun h ↦ ⟨hz, h⟩

omit [T2Space X] in
/-- The ambient isolated points are countable. -/
theorem isolated : {x : X | IsOpen ({x} : Set X)}.Countable := by
  obtain ⟨D, hd, h⟩ := exists_countable_dense X
  refine hd.mono fun x hx ↦ ?_
  obtain ⟨_, rfl, hy⟩ := dense_iff_inter_open.mp h _ hx (singleton_nonempty x)
  exact hy

/-- Any uncountable set contains an uncountable nowhere dense
subset, provided the bounding number is strictly above aleph one. -/
theorem thin (hb : ¬ boundingNumber = ℵ₁) (hu : ¬ A.Countable) :
    ∃ D ⊆ A, IsNowhereDense D ∧ ¬ D.Countable := by
  let I := {x : X | IsOpen ({x} : Set X)}
  have h : ¬ (A \ I).Countable := fun hm ↦ hu ((hm.union isolated).mono fun _ ha ↦
    or_iff_not_imp_right.mpr fun h ↦ ⟨ha, h⟩)
  have ha : ℵ₁ ≤ #(A \ I : Set X) := by
    rwa [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
  obtain ⟨B, hs, hc⟩ := le_mk_iff_exists_subset.mp ha
  have ht : #B < Cardinal.lift.{u} boundingNumber := by
    rw [hc]
    simpa using Cardinal.lift_lt.{0, u}.mpr
      (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb))
  obtain ⟨S, hn, hd, he⟩ := isMeagre_iff_countable_union_isNowhereDense.mp
    (meagre ht (fun _ hx ↦ (hs hx).2))
  by_contra! small
  have hc' : B.Countable := by
    apply (hd.biUnion fun s h ↦ small (B ∩ s)
      (inter_subset_left.trans (hs.trans sdiff_subset)) ((hn s h).mono inter_subset_right)).mono
    intro b hh
    obtain ⟨s, hm, hy⟩ := mem_sUnion.mp (he hh)
    exact mem_iUnion₂.mpr ⟨s, hm, hh, hy⟩
  exact (aleph_one_le_iff.mp hc.ge).not_ge (le_aleph0_iff_set_countable.mpr hc')

end TopologyByExample.NodecDensity
