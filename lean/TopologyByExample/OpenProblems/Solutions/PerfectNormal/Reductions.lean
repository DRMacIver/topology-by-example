/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Faithfulness
public import TopologyByExample.OpenProblems.Conditional.UnderDiamond
public import TopologyByExample.OpenProblems.Conditional.UnderMartinsAxiom
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Fourteen perfectly normal space questions reduce to three sentences

The noncompactness questions TBE-OP-4862–4867 and 4871–4872 are equivalent.
TBE-OP-4826, 4829, 4945 and 5001 reduce to the compact nonseparability question.
TBE-OP-4827 and 4828 ask for nonseparability under countable or sequential compactness.

The equivalences are in the ambient universe. A proof of independence for one of the
three sentences could be transported to the corresponding questions by
`IndependentOfZFC.congr`. The last section makes each faithfulness proof explicit.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open Set Topology TopologicalSpace

open FrontierMined TopologyByExample.Forcing

variable {X : Type} [TopologicalSpace X]

private theorem seq_of_countablyCompact [PerfectlyNormalSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X := by
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  infer_instance

private theorem not_lindelof [CountablyCompactSpace X] (hn : ¬ CompactSpace X) :
    ¬ LindelofSpace X :=
  fun _ ↦ hn ⟨IsLindelof.isCompact CountablyCompactSpace.isCountablyCompact_univ isLindelof_univ⟩

/-- The three covering properties agree in the countably compact setting. -/
theorem op4862 :
    OtherPropsFrontier08T6AndNotLindelofAndCountCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, not_lindelof hn, hc⟩

/-- First countability supplies the stronger compactness condition. -/
theorem op4863 :
    OtherPropsFrontier09T6AndNotLindelofAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4862]
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A perfectly normal countably compact space is sequentially compact. -/
theorem op4865 :
    OtherPropsFrontier11T6AndNotCompactAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- Noncompactness suffices to rule out σ-compactness. -/
theorem op4866 :
    OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ not_lindelof hn inferInstance, hc⟩

/-- The sequential version of the σ-compactness question. -/
theorem op4867 :
    OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4866]
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A cone converts failure of compactness into failure of weak local compactness. -/
theorem op4871 :
    OtherPropsFrontier20T6AndCountCompactAndNotWlc ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hc, hn⟩
    exact ⟨Y, inferInstance, h, fun _ ↦ hn inferInstance, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    have : Nonempty Y := by
      by_contra! he
      exact hn inferInstance
    exact ⟨UniformCone Y, inferInstance, UniformCone.perfectlyNormalSpace_iff.2 h,
      UniformCone.countablyCompactSpace_iff.2 hc,
      fun hw ↦ hn (UniformCone.weaklyLocallyCompactSpace_iff.1 hw)⟩

/-- The cone reduction also yields sequential compactness. -/
theorem op4872 :
    OtherPropsFrontier21T6AndSeqCompactAndNotWlc ↔
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rw [← op4871]
  constructor
  · rintro ⟨Y, _, h, _, hn⟩
    exact ⟨Y, inferInstance, h, inferInstance, hn⟩
  · rintro ⟨Y, _, h, _, hn⟩
    exact ⟨Y, inferInstance, h, seq_of_countablyCompact, hn⟩

/-- A σ-compact nonseparable space has a compact nonseparable subspace. -/
theorem op4826 :
    OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, hc⟩
    by_contra he
    apply hn
    apply separableSpace_of_sigmaCompactSpace
    intro K hK
    by_contra hk
    exact he ⟨K, inferInstance, inferInstance, hk, isCompact_iff_compactSpace.mp hK⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩

/-- Taking the separation quotient preserves nonseparability and perfect normality. -/
theorem op4945 :
    CompactHausdorffFrontierNotSeparablePerfectlyNormal ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨Y, _, hc, _, h, hn⟩
    exact ⟨Y, inferInstance, h, hn, hc⟩
  · rintro ⟨Y, _, h, hn, hc⟩
    exact ⟨SeparationQuotient Y, inferInstance, inferInstance, inferInstance, inferInstance,
      fun _ ↦ hn SeparationQuotient.separableSpace_of_separableSpace⟩

/-- The countable and sequential variants of nonseparability coincide. -/
theorem op4828 :
    OtherPropsFrontier19T6AndNotSeparableAndSeqCompact ↔
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  constructor
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, inferInstance⟩
  · rintro ⟨Y, _, h, hn, _⟩
    exact ⟨Y, inferInstance, h, hn, seq_of_countablyCompact⟩

/-- A compact nonseparable example also settles the countably compact case. -/
theorem op4827_of_op4829 :
    OtherPropsFrontier23T6AndNotSeparableAndCompact →
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  rintro ⟨Y, _, h, hn, _⟩
  exact ⟨Y, inferInstance, h, hn, inferInstance⟩

/-- The only possible discrepancy between the separability questions forces 4864. -/
theorem op4829_or_op4864_of_op4827 :
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact →
    OtherPropsFrontier23T6AndNotSeparableAndCompact ∨
    OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rintro ⟨Y, _, h, hn, hc⟩
  by_cases hK : CompactSpace Y
  · exact Or.inl ⟨Y, inferInstance, h, hn, hK⟩
  · exact Or.inr ⟨Y, inferInstance, h, hK, hc⟩

/-- Transport independence along the cone reduction, given a certificate for TBE-OP-4864. -/
def transfer4872 (cert :
    IndependentOfZFC OtherPropsFrontier10T6AndNotCompactAndCountCompact) :
    IndependentOfZFC OtherPropsFrontier21T6AndSeqCompactAndNotWlc :=
  cert.congr op4872.symm

/-- Countable tightness lets a countable dense set in the closure be approximated from within. -/
theorem separable_of_closure [CountablyTightSpace X] (A : Set X)
    [SeparableSpace (closure A)] : SeparableSpace A := by
  obtain ⟨D, hDc, hDA, hD⟩ := exists_countable_dense_subset (closure A)
  choose C hCA hCc hmem using fun d : D ↦ CountablyTightSpace.out A d.val (hDA d.property)
  let : Countable D := hDc.to_subtype
  let T := ⋃ d : D, C d
  have hT : T.Countable := countable_iUnion hCc
  have hTA : T ⊆ A := iUnion_subset hCA
  have hDT : D ⊆ closure T := fun d hd ↦
    closure_mono (subset_iUnion C ⟨d, hd⟩) (hmem ⟨d, hd⟩)
  have hAT : A ⊆ closure T := subset_closure.trans (hD.trans
    (closure_minimal hDT isClosed_closure))
  refine ⟨⟨Subtype.val ⁻¹' T, hT.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr hTA]
  exact hAT x.property

/-- The closure of a nonseparable subspace of a perfectly normal compactum is a witness. -/
theorem op5001 :
    CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable ↔
    OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  rw [← op4945]
  constructor
  · rintro ⟨Y, _, hc, hn, h, ht⟩
    have : FirstCountableTopology Y :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    have : CountablyTightSpace Y := CompactHausdorff.sequential_countablyTight
    by_contra he
    refine hn ⟨fun A ↦ ?_⟩
    have : SeparableSpace (closure A) := by
      by_contra ha
      exact he ⟨closure A, inferInstance, isCompact_iff_compactSpace.mp isClosed_closure.isCompact,
        inferInstance, inferInstance, ha⟩
    exact separable_of_closure A
  · rintro ⟨Y, _, hc, ht, h, hn⟩
    exact ⟨Y, inferInstance, hc, fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable, h, ht⟩

/-- A countably compact perfectly normal noncompact space has a noncompact separable
closed subspace. As in the proof of Weiss’s theorem, extract a countable set whose
closure contains uncountably many terms of a right-separated sequence. -/
theorem exists_countable_noncompact_closure [PerfectlyNormalSpace X] [CountablyCompactSpace X]
    (h : ¬ CompactSpace X) : ∃ D : Set X, D.Countable ∧ ¬ IsCompact (closure D) := by
  obtain ⟨y, V, hopen, hmem, hsep⟩ := exists_closure_rightSeparated (not_lindelof h)
  obtain ⟨G, hG, he⟩ := isGδ_iff_eq_iInter_nat.mp (isOpen_iUnion hopen).isClosed_compl.isGδ
  have hU : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
  have hcov : (univ : Set OmegaOne) = ⋃ n, {α | y α ∈ (G n)ᶜ} := by
    refine (eq_univ_of_forall fun α ↦ ?_).symm
    have hy : y α ∈ ⋃ n, (G n)ᶜ := hU ▸ mem_iUnion.mpr ⟨α, hmem α⟩
    simpa using hy
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! hall
    exact not_countable_univ (hcov ▸ countable_iUnion hall)
  obtain ⟨C, hC, hc, hunc⟩ := exists_countable_closure_uncountable
    (fun _ hs ↦ hs.isGδ) y V hopen hmem hsep hm
  refine ⟨y '' C, hc.image _, fun hK ↦ ?_⟩
  have hsubset : y '' C ⊆ (G m)ᶜ := image_subset_iff.mpr hC
  have hcover : closure (y '' C) ⊆ ⋃ α, V α := by
    rw [hU]
    exact (closure_minimal hsubset (hG m).isClosed_compl).trans (subset_iUnion (fun n ↦ (G n)ᶜ) m)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover V hopen hcover
  obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
  refine hunc ((OmegaOne.countable_Iic b).mono fun α ha ↦ ?_)
  obtain ⟨β, hβ, ht⟩ := mem_iUnion₂.mp (hs ha.2)
  exact le_trans (le_of_not_gt fun hlt ↦ hsep β α hlt (subset_closure ht)) (hb hβ)

/-- In the noncompactness question it suffices to consider separable Hausdorff witnesses. -/
theorem small_witness :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact ↔
      ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ PerfectlyNormalSpace Y ∧
        SeparableSpace Y ∧ CountablyCompactSpace Y ∧ ¬ CompactSpace Y := by
  constructor
  · rintro ⟨Y, _, _, hn, _⟩
    obtain ⟨D, hD, hnc⟩ := exists_countable_noncompact_closure hn
    have : CountablyCompactSpace (closure D) :=
      isCountablyCompact_iff_countablyCompactSpace.mp isClosed_closure.isCountablyCompact
    have : SeparableSpace (closure D) := by
      refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
      rw [closure_subtype, Subtype.image_preimage_val, inter_eq_right.mpr subset_closure]
      exact x.property
    exact ⟨SeparationQuotient (closure D), inferInstance, inferInstance, inferInstance,
      inferInstance, inferInstance, fun hk ↦ hnc (isCompact_iff_compactSpace.mpr
        (SeparationQuotient.compactSpace_iff.mp hk))⟩
  · rintro ⟨Y, _, _, h, _, hc, hn⟩
    exact ⟨Y, inferInstance, h, hn, hc⟩

/-- Three further existence questions follow from the same separable closed subspace. -/
theorem consequences_of_op4864 (h : OtherPropsFrontier10T6AndNotCompactAndCountCompact) :
    OtherPropsFrontier06T6AndSeparableAndNotLindelof ∧
    OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865 ∧
    OtherPropertiesRowMUA5x077CompletelyRegularAndFirstCountableAndSeparableAH2084BB := by
  obtain ⟨Y, _, _, hp, hs, hc, hn⟩ := small_witness.mp h
  have hf : FirstCountableTopology Y :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact ⟨⟨Y, inferInstance, hp, hs, not_lindelof hn⟩,
    ⟨Y, inferInstance, hc, hf, not_lindelof hn, inferInstance, hs⟩,
    ⟨Y, inferInstance, hn, inferInstance, hf, hs, seq_of_countablyCompact⟩⟩

/-! ## Faithfulness for the other eleven catalogue propositions -/

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4862 in the ambient universe. -/
theorem faithful4862 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier08T6AndNotLindelofAndCountCompact :=
  faithful4864.trans op4862.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4863 in the ambient universe. -/
theorem faithful4863 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier09T6AndNotLindelofAndSeqCompact :=
  faithful4864.trans op4863.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4865 in the ambient universe. -/
theorem faithful4865 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier11T6AndNotCompactAndSeqCompact :=
  faithful4864.trans op4865.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4866 in the ambient universe. -/
theorem faithful4866 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact :=
  faithful4864.trans op4866.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4867 in the ambient universe. -/
theorem faithful4867 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact :=
  faithful4864.trans op4867.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4871 in the ambient universe. -/
theorem faithful4871 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier20T6AndCountCompactAndNotWlc :=
  faithful4864.trans op4871.symm

/-- The sentence for TBE-OP-4864 also expresses TBE-OP-4872 in the ambient universe. -/
theorem faithful4872 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4864 ↔
      OtherPropsFrontier21T6AndSeqCompactAndNotWlc :=
  faithful4864.trans op4872.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-4826 in the ambient universe. -/
theorem faithful4826 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact :=
  faithful4829.trans op4826.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-4945 in the ambient universe. -/
theorem faithful4945 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      CompactHausdorffFrontierNotSeparablePerfectlyNormal :=
  faithful4829.trans op4945.symm

/-- The sentence for TBE-OP-4829 also expresses TBE-OP-5001 in the ambient universe. -/
theorem faithful5001 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4829 ↔
      CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable :=
  faithful4829.trans op5001.symm

/-- The sentence for TBE-OP-4827 also expresses TBE-OP-4828 in the ambient universe. -/
theorem faithful4828 :
    Satisfies (Set.univ : Set ZFSet.{0}) sentence4827 ↔
      OtherPropsFrontier19T6AndNotSeparableAndSeqCompact :=
  faithful4827.trans op4828.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
