/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Covering dimension and covering properties of nodec spaces

An open cover admits a disjoint partial shrinking with dense union.
If nowhere dense sets are closed, the missed set is closed discrete.
A second disjoint shrinking covers it under suitable separation
conditions. The two families give a shrinking of order at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

variable {X ι : Type*} [TopologicalSpace X]

/-- Well-order the cover and remove the closure of all earlier members. -/
theorem dense_partial_shrinking (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ Dense (⋃ i, V i) := by
  let S (i : ι) := ⋃ j, ⋃ (_ : WellOrderingRel j i), U j
  let V (i : ι) := U i \ closure (S i)
  have hd (i j : ι) (h : WellOrderingRel i j) : Disjoint (V i) (V j) :=
    disjoint_left.mpr fun x hi hj ↦ hj.2 (subset_closure
      (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
  refine ⟨V, fun i ↦ (ho i).sdiff isClosed_closure, fun _ ↦ sdiff_subset, ?_, ?_⟩
  · intro i j h
    rcases trichotomous_of WellOrderingRel i j with hij | h' | hji
    · exact hd i j hij
    · exact (h h').elim
    exact (hd j i hji).symm
  refine dense_iff_inter_open.mpr ?_
  rintro G hg ⟨x, hx⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc x
  let T := {j | (G ∩ U j).Nonempty}
  obtain ⟨j, ⟨y, hy, hj⟩, hm⟩ := (WellOrderingRel.isWellOrder (α := ι)).wf.has_min T
    ⟨i, x, hx, hi⟩
  refine ⟨y, hy, mem_iUnion.mpr ⟨j, hj, fun he ↦ ?_⟩⟩
  obtain ⟨z, hz, hsz⟩ := mem_closure_iff.mp he G hg hy
  obtain ⟨k, hk, hu⟩ := mem_iUnion₂.mp hsz
  exact hm k ⟨z, hz, hu⟩ hk

private theorem countable_cover_boundary [NormalSpace X] [Countable ι] (h : NodecSpace X)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    {B : Set X} (hb : IsNowhereDense B) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧ B ⊆ ⋃ i, W i := by
  choose G hg hg' hcl using fun i ↦ normal_exists_closure_subset
    (h (B ∩ U i) (hb.mono inter_subset_left)) (ho i) inter_subset_right
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat ι
  let S (i : ι) := {j | f j < f i}
  have hs (i : ι) : (S i).Finite := (finite_Iio (f i)).preimage hf.injOn
  let W (i : ι) := G i \ ⋃ j ∈ S i, closure (G j)
  have hd (i j : ι) (h : f i < f j) : Disjoint (W i) (W j) :=
    disjoint_left.mpr fun x hi hj ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, subset_closure hi.1⟩)
  refine ⟨W, fun i ↦ (hg i).sdiff ((hs i).isClosed_biUnion fun _ _ ↦ isClosed_closure),
    fun i ↦ sdiff_subset.trans (subset_closure.trans (hcl i)), ?_, ?_⟩
  · intro i j h
    rcases lt_or_gt_of_ne (hf.ne h) with h | h
    · exact hd i j h
    exact (hd j i h).symm
  intro x hx
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc x
  obtain ⟨j, hj, hm⟩ := (measure f).wf.has_min {k | x ∈ U k} ⟨i, hi⟩
  refine mem_iUnion.mpr ⟨j, hg' j ⟨hx, hj⟩, fun he ↦ ?_⟩
  obtain ⟨k, hk, hy⟩ := mem_iUnion₂.mp he
  exact hm k (hcl k hy) hk

private theorem cover_boundary [CollectionwiseHausdorffSpace X] (h : NodecSpace X)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    {B : Set X} (hb : IsNowhereDense B) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧ B ⊆ ⋃ i, W i := by
  obtain ⟨G, hg, hx, hd⟩ := CollectionwiseHausdorffSpace.expand B (h B hb)
    (iff_discrete.mp h B hb)
  choose f hf using fun x : B ↦ iUnion_eq_univ_iff.mp hc x.val
  let W (i : ι) := U i ∩ ⋃ x : B, ⋃ (_ : f x = i), G x
  refine ⟨W, fun i ↦ (ho i).inter (isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ hg x),
    fun _ ↦ inter_subset_left, ?_, fun x hxb ↦ ?_⟩
  · intro i j h
    refine disjoint_left.mpr fun x hi hj ↦ ?_
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hi.2
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hj.2
    exact disjoint_left.mp (hd (show a ≠ b from fun he ↦ h
      (ha.symm.trans ((congrArg f he).trans hb)))) hxa hxb
  exact mem_iUnion.mpr ⟨f ⟨x, hxb⟩, hf ⟨x, hxb⟩, mem_iUnion₂.mpr
    ⟨⟨x, hxb⟩, rfl, hx ⟨x, hxb⟩⟩⟩

private theorem two_families (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ)
    (h : ∀ {B : Set X}, IsNowhereDense B →
      ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i) ∧
        Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧ B ⊆ ⋃ i, W i) :
    ∃ V W : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, IsOpen (W i)) ∧
      (∀ i, V i ∪ W i ⊆ U i) ∧ Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧ (⋃ i, V i) ∪ (⋃ i, W i) = univ := by
  obtain ⟨V, hv, hs, hd, hdense⟩ := dense_partial_shrinking U ho hc
  obtain ⟨W, hw, ht, he, hr⟩ := h
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_iUnion hv, hdense⟩).2
  exact ⟨V, W, hv, hw, fun i ↦ union_subset (hs i) (ht i), hd, he,
    eq_univ_of_forall fun _ ↦ or_iff_not_imp_left.mpr fun hx ↦ hr hx⟩

/-- Every countable open cover of a normal nodec space admits a refinement
consisting of two disjoint families. -/
theorem countable_disjoint_refinement [NormalSpace X] [Countable ι] (h : NodecSpace X)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ V W : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, IsOpen (W i)) ∧
      (∀ i, V i ∪ W i ⊆ U i) ∧ Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧ (⋃ i, V i) ∪ (⋃ i, W i) = univ :=
  two_families U ho hc (countable_cover_boundary h U ho hc)

/-- In a collectionwise Hausdorff nodec space, arbitrary open covers admit
a refinement consisting of two disjoint families. -/
theorem disjoint_refinement [CollectionwiseHausdorffSpace X] (h : NodecSpace X)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ V W : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, IsOpen (W i)) ∧
      (∀ i, V i ∪ W i ⊆ U i) ∧ Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧ (⋃ i, V i) ∪ (⋃ i, W i) = univ :=
  two_families U ho hc (cover_boundary h U ho hc)

end TopologyByExample.NodecSpace
