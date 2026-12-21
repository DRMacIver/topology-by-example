/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.TreeDispersion
import TopologyByExample.Spaces.PrunedRigidity
import all TopologyByExample.Spaces.PrunedTree
import TopologyByExample.Theorems.CutMore
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SumRigidSeparation

/-!
# Two prunings of a marked tree of circles

The two prunings differ at a single point of infinite depth. The number of components
left by puncturing at any mark is the same in both spaces and uniquely identifies
that mark. Thus the prunings have no homeomorphism between them.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter
open TopologyByExample.RigidPseudoArcTree
open TopologyByExample.RigidPseudoArcTree.Schedule (parent_lt)

namespace TopologyByExample.OpenProblems.Resolved.PrunedCircleTreePair

noncomputable section

local instance : Nontrivial Circle := Circle.nontrivial
local instance : LocallyPathConnectedSpace Circle := Circle.locallyPathConnectedSpace

private def marks : Marking Circle :=
  let h := Schedule.exists_dense_marks (1 : Circle)
  ⟨1, h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2,
    CutMore.circle_puncture⟩

private abbrev Tree := marks.Tree

private abbrev stage (n : ℕ) : Set Tree := finiteStage n

local instance : CompactSpace Tree := compactSpace_attached _ _ _

private theorem local_range {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [CompactSpace A] [LocallyConnectedSpace A] [T2Space B] {f : A → B}
    (hf : Continuous f) : LocallyConnectedSpace (range f) :=
  (IsQuotientMap.of_surjective_continuous rangeFactorization_surjective
    hf.rangeFactorization).isCoinducing.locallyConnectedSpace

private theorem stage_local (n : ℕ) : LocallyConnectedSpace (stage (n + 1)) := by
  induction n with
  | zero =>
    unfold stage
    rw [finiteStage_one_eq parent_lt]
    exact local_range (continuous_stagePiece parent_lt _)
  | succ n ih =>
    have : CompactSpace (stage (n + 1)) :=
      isCompact_iff_compactSpace.mp (isClosed_finiteStage _).isCompact
    have : LocallyConnectedSpace (stage (n + 1) ⊕ Circle) :=
      locallyConnectedSpace_sum_iff.mpr ⟨ih, inferInstance⟩
    let f : stage (n + 1) ⊕ Circle → Tree :=
      Sum.elim Subtype.val (stagePiece parent_lt marks.base marks.label (n + 1))
    have hf : Continuous f :=
      continuous_subtypeVal.sumElim (continuous_stagePiece parent_lt _)
    have he : stage (n + 1 + 1) = range f := by
      unfold stage
      rw [finiteStage_succ_eq (attachment := marks.label) parent_lt (fun _ _ ↦ marks.ne _)]
      simp only [f, Sum.elim_range, Subtype.range_coe]
    rw [he]
    exact local_range hf

variable {S T : Set Tree}

private theorem subtree_local (hS : ∀ n, stage n ⊆ S) : LocallyConnectedSpace S := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x W hw
  obtain ⟨U, huw, hu, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨B, hb, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨I, u, hi, hsub⟩ := isOpen_pi_iff.mp hb x.val.val hx
  let N := I.sup id + 1
  have hlt (i : ℕ) (hi : i ∈ I) : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  let r (z : S) : stage N := ⟨trunc parent_lt N z.val, trunc_mem_finiteStage parent_lt N _⟩
  have hr : Continuous r :=
    ((continuous_trunc parent_lt N).comp continuous_subtypeVal).subtype_mk _
  let D := ((↑I : Set ℕ).pi u)
  let g (z : stage N) := z.val.val
  have hg : Continuous g := continuous_subtypeVal.comp continuous_subtypeVal
  have hd : IsOpen D := isOpen_set_pi I.finite_toSet (fun i h ↦ (hi i h).1)
  have he (z : S) : g (r z) ∈ D ↔ z.val.val ∈ D := by
    have heq (i : ℕ) (h : i ∈ I) : g (r z) i = z.val.val i := by
      simp [g, r, trunc, hlt i h]
    exact ⟨fun h i hi ↦ (heq i hi) ▸ h i hi, fun h i hi ↦ (heq i hi).symm ▸ h i hi⟩
  have hxD : r x ∈ g ⁻¹' D := (he x).mpr fun i h ↦ (hi i h).2
  obtain ⟨A, ha, hac, has⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (stage_local (I.sup id)) (r x) _ ((hd.preimage hg).mem_nhds hxD)
  refine ⟨r ⁻¹' A, hr.continuousAt ha, ?_,
    fun z hz ↦ huw (hsub ((he z).mp (has hz)))⟩
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  have hset : Subtype.val '' (r ⁻¹' A) = S ∩ trunc parent_lt N ⁻¹' (Subtype.val '' A) := by
    ext z
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, r y, hy, rfl⟩
    · rintro ⟨hz, y, hy, heq⟩
      have hy' : y = r ⟨z, hz⟩ := Subtype.ext heq
      exact ⟨⟨z, hz⟩, show r ⟨z, hz⟩ ∈ A from hy' ▸ hy, rfl⟩
  rw [hset]
  refine marks.preconnected_inter_subtree hS (preconnected_preimage_trunc parent_lt
    (hac.image _ continuous_subtypeVal.continuousOn)
    (image_subset_iff.mpr fun y _ ↦ y.property)) ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  intro z hz
  rw [mem_preimage, trunc_trunc parent_lt hn]
  exact hz

private theorem marked_unique (i k : ℕ) (y : Tree)
    (h : punctureComponentCount y = punctureComponentCount (marks.point i k)) :
    y = marks.point i k := by
  rw [marks.mark_count] at h
  by_cases hm : ∃ j l, marks.point j l = y
  · obtain ⟨j, l, rfl⟩ := hm
    rw [marks.mark_count] at h
    have hij : (j, l) = (i, k) := Schedule.multiplicity_injective (Nat.add_left_cancel h)
    exact congrArg (fun p : ℕ × ℕ ↦ marks.point p.1 p.2) hij
  rw [marks.unmarked_component_count (fun j l he ↦ hm ⟨j, l, he⟩)] at h
  omega

private theorem subtree_eq (hS : ∀ n, stage n ⊆ S) (hT : ∀ n, stage n ⊆ T)
    (f : S ≃ₜ T) : S = T := by
  have he : (fun x : S ↦ (f x).val) = Subtype.val := by
    refine (continuous_subtypeVal.comp f.continuous).ext_on
      (marks.dense_retained hS) continuous_subtypeVal ?_
    rintro _ ⟨⟨i, k⟩, rfl⟩
    have h := punctureComponentCount_homeomorph f (marks.retainedPoint hS i k)
    rw [marks.puncture_count_subtree hT, marks.puncture_count_subtree hS] at h
    exact marked_unique i k _ h
  ext z
  constructor
  · intro hz
    exact (show (f ⟨z, hz⟩).val = z from congrFun he ⟨z, hz⟩) ▸ (f ⟨z, hz⟩).property
  · intro hz
    obtain ⟨x, hx⟩ := f.surjective ⟨z, hz⟩
    have h : x.val = z := (congrFun he x).symm.trans (congrArg Subtype.val hx)
    exact h ▸ x.property

private theorem subtree_disp (S : Set Tree) : HasCountableDispersionSet S := by
  have := PolishSpaces.circle_hasCountableDispersionSet
  have : HasCountableDispersionSet Tree :=
    countableDispersion_attached parent_lt (fun _ _ ↦ marks.ne _)
  exact hasCountableDispersionSet_of_injective Subtype.val_injective continuous_subtypeVal

private theorem tree_sum (hS : ∀ n, stage n ⊆ S) (hT : ∀ n, stage n ⊆ T)
    (hp : PolishSpace S) (hq : PolishSpace T) (hs : NowhereLocallyCompactSpace S)
    (ht : NowhereLocallyCompactSpace T) (hne : S ≠ T) :
    FrontierMined.PolishObstructionRowMUA11629 := by
  have := marks.connected_subtree hS
  have := marks.connected_subtree hT
  have := marks.rigid_subtree hS
  have := marks.rigid_subtree hT
  refine ⟨S ⊕ T, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_preconnectedSpace_sum (X := S) (Y := T) inferInstance,
    locallyConnectedSpace_sum_iff.mpr ⟨subtree_local hS, subtree_local hT⟩,
    PolishSpaces.sum_hasCountableDispersionSet_iff.mpr ⟨subtree_disp S, subtree_disp T⟩,
    PolishSpaces.sum_nowhereLocallyCompact_iff.mpr ⟨hs, ht⟩, ?_⟩
  apply HomeoGroups.rigidSpace_sum_of_forall_not_isClopen_left
  intro f hf hc
  have hsur : Function.Surjective f := range_eq_univ.mp (hc.eq_univ (range_nonempty f))
  exact hne (subtree_eq hS hT (hf.toHomeomorphOfSurjective hsur))

/-- Restoring one point to a pruned tree of circles gives the second rigid summand
for TBE-OP-11629. -/
public theorem exists_pair : FrontierMined.PolishObstructionRowMUA11629 := by
  have := marks.connected
  have := marks.nontrivial
  have : PolishSpace Tree := polishSpace_attached _ _ _
  obtain ⟨S, hS, hp, hs, hc, hd⟩ := marks.exists_pruned
  obtain ⟨x, hx⟩ := hd.nonempty
  let D := Sᶜ ∩ ({x} : Set Tree)ᶜ
  have hD : Dense D := by
    rw [dense_iff_inter_open]
    intro U hu hU
    obtain ⟨y, hy, hyu⟩ := (dense_compl_singleton x).exists_mem_open hu hU
    obtain ⟨z, hz, hzy, hzu⟩ := hd.exists_mem_open
      (isOpen_compl_singleton.inter hu) ⟨y, hy, hyu⟩
    exact ⟨z, hzu, hz, hzy⟩
  have hT (n : ℕ) : stage n ⊆ Dᶜ := fun _ hz h ↦ h.1 (hS n hz)
  have hkeep : Dense Dᶜ := (dense_finiteStages parent_lt).mono (iUnion_subset hT)
  refine tree_sum hS hT hp (hc.mono inter_subset_left).isGδ_compl.polishSpace hs
    (Marking.nowhere_of_dense_compl hD hkeep) ?_
  intro he
  have hx' : x ∈ Dᶜ := fun h ↦ h.2 rfl
  exact hx (he.symm ▸ hx')

end

end TopologyByExample.OpenProblems.Resolved.PrunedCircleTreePair
