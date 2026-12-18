/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchTip
public import TopologyByExample.Theorems.PrivateConvergence
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.DiscreteSubset

/-!
# Coherence after adding private leaves to the binary tree with a tip

A finite subcover of the original points leaves only finitely many branches
to check. On each branch, one of the two compact saturated sets has only
isolated leaves left over, since two nonempty saturated traces on a chain
must meet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.BranchTip

open PrivateExtension

variable {K L : Set (PrivateExtension Space)}

private theorem finite_of_no_base (hk : IsCompact K) (hn : ¬ ∃ x, base x ∈ K) :
    K.Finite := by
  apply hk.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro (x | ⟨x, i⟩) hx
  · exact (hn ⟨x, hx⟩).elim
  exact ⟨_, open_leaf x i, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

private theorem contains (hs : IsSaturated K) {x y : Space} (hx : base x ∈ K) (hy : y ⤳ x) :
    base y ∈ K :=
  isSaturated_iff_forall_specLE.mp hs _ hx _ (specLE_iff_specializes.mpr
    (hy.map embedding.continuous))

private theorem finite_above_line (hk : IsCompact K) (sk : IsSaturated K)
    (hl : IsCompact L) (sl : IsSaturated L) {W : Set Space}
    (hw : IsOpen W) (hs : base ⁻¹' (K ∩ L) ⊆ W) (A : Set ℕ) :
    ((K ∩ L) ∩ expand (line A \ W)).Finite := by
  have hc : IsClosed (expand (line A \ W)) :=
    ((closed_line A).sdiff hw).preimage continuous_proj
  by_cases h : ∃ x, base x ∈ K ∩ expand (line A \ W)
  · obtain ⟨x, hx, hxa, hxw⟩ := h
    refine (finite_of_no_base (hl.inter_right hc) ?_).subset
      (inter_subset_inter inter_subset_right Subset.rfl)
    rintro ⟨y, hy, hya, hyw⟩
    rcases comparable hxa hya with he | he
    · exact hxw (hs ⟨hx, contains sl hy he⟩)
    exact hyw (hs ⟨contains sk hx he, hy⟩)
  exact (finite_of_no_base (hk.inter_right hc) h).subset
    (inter_subset_inter inter_subset_left Subset.rfl)

/-- The private extension of the binary tree with its generic tip is coherent. -/
theorem private_coherent : CoherentSpace (PrivateExtension Space) := by
  classical
  refine ⟨fun K L hk sk hl sl ↦ ?_⟩
  by_cases h : ∃ x, base x ∈ K
  case neg => exact ((finite_of_no_base hk h).subset inter_subset_left).isCompact
  by_cases h' : ∃ y, base y ∈ L
  case neg => exact ((finite_of_no_base hl h').subset inter_subset_right).isCompact
  obtain ⟨x, hx⟩ := h
  obtain ⟨y, hy⟩ := h'
  have ht : base tip ∈ K ∩ L :=
    ⟨contains sk hx (spec (empty_subset _)), contains sl hy (spec (empty_subset _))⟩
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  have hcomp := (noetherianSpace_iff_isCompact.mp (inferInstance : NoetherianSpace Space))
    (base ⁻¹' (K ∩ L))
  obtain ⟨I, hi⟩ := hcomp.elim_finite_subcover (fun i ↦ base ⁻¹' U i)
    (fun i ↦ (ho i).preimage embedding.continuous) fun z hz ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show base z ∈ K ∩ L from hz))
      exact mem_iUnion.mpr ⟨i, hi⟩
  let V := ⋃ i ∈ I, U i
  have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
  have hs : base ⁻¹' (K ∩ L) ⊆ base ⁻¹' V := by simpa [V] using hi
  have hw := hv.preimage embedding.continuous
  obtain ⟨F, hf, hsub⟩ := (hw tip (hs ht)).2
  have hfin := hf.biUnion fun A _ ↦ finite_above_line hk sk hl sl hw hs A
  have hr : ((K ∩ L) \ V).Finite := by
    apply hfin.subset
    rintro z ⟨hz, hn⟩
    have hm : proj z ∉ base ⁻¹' V := fun h ↦ hn (expand_subset hv (show z ∈ expand _ from h))
    obtain ⟨A, ha, hA⟩ := mem_iUnion₂.mp (hsub hm)
    exact mem_iUnion₂.mpr ⟨A, ha, hz, hA, hm⟩
  obtain ⟨J, hj⟩ := hr.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨I ∪ J, fun z hz ↦ ?_⟩
  by_cases h : z ∈ V
  · obtain ⟨i, hi, hz'⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hz'⟩
  obtain ⟨i, hi, hz'⟩ := mem_iUnion₂.mp (hj ⟨hz, h⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hz'⟩

end TopologyByExample.BranchTip
