/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.Forcing.SequentialModels.FarRelation
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Theorems.QSetExtent
public import TopologyByExample.Forcing.FarRelationRows.CopyRows
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.SequentialModels.QSetSentence

/-!
# Free sequences with Cohen reals and without Souslin trees and `Q`-sets

* `exists_cohen_freeSequences_profile`: a model in which every splitting relation of being far has a
  free sequence of length `ω₁`, there are no uncountable `Q`-set and no Souslin tree,
  `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`. The other values of the profile
  are determined by these.
* `cohenFreeSequenceHypothesesConsistentWithZFC`: the same statement about the universe is
  consistent with ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect CardinalCharacteristics SetTheory
open scoped Cardinal

/-- **Free sequences, Cohen reals, no Souslin trees and no `Q`-sets.** There is a model with the
profile of the Cohen model without Souslin trees, in which `2^ℵ₁ = 𝔠 = ℵ₂` and every splitting
relation of being far has a free sequence of length `ω₁`. -/
theorem exists_cohen_freeSequences_profile : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier := by
  obtain ⟨M, B, G, hG, hGCH, hfree, hT, hc, hn, hs, hb, hcov, hd⟩ :=
    exists_cohen_freeSequences_noTree.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hA' := supplies_withTree_isPicIn (B := B) hA
  have hAll := allPic_withFree B hA'
  have hQ := not_existsQSetIn_withTree B hCH hA
    (supplies_cohen_countable.mono fun _ _ h ↦ .inr h) hG
  have hp : PowerAleph1EqContinuumIn (finalModel hG).carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (powersetIn_aleph1_le_of_size M _ hGCH (hAll.isProper_stage (ZFSet.mem_insert _ _))
        (hAll.aleph2CC hCH) (hasInjectionIn_trans (ForcingPoset.P_mem _)
          PartitionForcing.small_mem aleph2In_mem (hasInjectionIn_of_subset
            (ForcingPoset.P_mem _) (small_withFree B hA' hGCH)) (PartitionForcing.small_card hGCH))
        hG) hc.1
  have hv : InvariantValues (finalModel hG).carrier true false true true false false false :=
    { splitting := iff_of_true rfl hs
      bounding := iff_of_false Bool.false_ne_true (not_not_intro hb)
      dominating := iff_of_true rfl hd
      covering := iff_of_true rfl hcov
      uniformity := iff_of_false Bool.false_ne_true (not_not_intro hn)
      borel := iff_of_false Bool.false_ne_true (not_borelIn_of_boundingNumberEqAleph1In hb)
      partition := iff_of_false Bool.false_ne_true
        (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd) }
  exact ⟨_, UniverseProfile.holds_withoutTree (hv.cell_withoutTree false hc
    (iff_of_false Bool.false_ne_true (not_not_intro hp))) hT hQ, hc, hfree⟩

/-! ### The universe -/

/-- Free sequences for all splitting relations of being far, without uncountable `Q`-sets and
Souslin trees, together with the cardinal arithmetic and the cardinal characteristics of the Cohen
model. -/
@[expose] def CohenFreeSequenceHypotheses : Prop :=
  (SplittingFarHasFreeSequence ∧ ¬ ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    (splittingNumber = ℵ₁ ∧ boundingNumber = ℵ₁ ∧ meagreUniformityNumber = ℵ₁) ∧
    (dominatingNumber ≠ ℵ₁ ∧ meagreCoveringNumber ≠ ℵ₁) ∧ ¬ SuslinLine.ExistsBinarySouslinTree

/-- The model `M` satisfies the sentence of a certificate for `P`. -/
private def Witnessed (M : CTM.{0}) (P : Prop) : Prop :=
  ∃ h : ConsistentWithZFC P, Satisfies M.carrier h.sentence

private theorem Witnessed.and {M : CTM.{0}} {P Q : Prop} (hp : Witnessed M P)
    (hq : Witnessed M Q) : Witnessed M (P ∧ Q) := by
  obtain ⟨p, h⟩ := hp
  obtain ⟨q, k⟩ := hq
  exact ⟨p.and q ⟨M, h, k⟩, h, k⟩

private theorem Witnessed.of_sentence {M : CTM.{0}} {P : Prop}
    {Q : (K : Set ZFSet.{0}) → [TransitiveModel K] → Prop}
    (hQ : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (K : Set ZFSet.{0}) [TransitiveModel K], Satisfies K φ ↔ Q K)
    (hu : Q Set.univ ↔ P) (h : Q M.carrier) : Witnessed M P := by
  obtain ⟨φ, hs, hφ⟩ := hQ
  exact ⟨⟨φ, hs, (hφ _).trans hu, M, (hφ _).mpr h⟩, (hφ _).mpr h⟩

private theorem not_existsQSetIn_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (K : Set ZFSet.{0}) [TransitiveModel K], Satisfies K φ ↔ ¬ ExistsQSetIn K := by
  obtain ⟨φ, hs, hφ⟩ := ExistsQSetIn.exists_sentence
  exact ⟨.not φ, hs, fun K _ ↦ not_congr (hφ K)⟩

private theorem exists_witnessed : ∃ M : CTM.{0}, Witnessed M CohenFreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, hfree⟩ := exists_cohen_freeSequences_profile.{0}
  have hp : PowerAleph1EqContinuumIn M.carrier := by
    by_contra h
    exact absurd (hM.largePower.mpr h) (by decide)
  have hb : BoundingNumberEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeBounding.mpr h) (by decide)
  have hn : MeagreUniformityEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeUniformity.mpr h) (by decide)
  refine ⟨M, ((Witnessed.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
      splittingFarHasFreeSequenceIn_univ_iff hfree).and
      (.of_sentence not_existsQSetIn_sentence (not_congr existsQSetIn_univ_iff)
        (hM.noQSet.mp rfl))).and
    ((Witnessed.and ?_ ?_).and ((Witnessed.and ?_ (Witnessed.and ?_ ?_)).and
      ((Witnessed.and ?_ ?_).and ?_)))⟩
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  · exact ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩
  · exact ⟨splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_splittingNumberEqAleph1Sentence_iff.mpr (hM.smallSplitting.mp rfl)⟩
  · exact ⟨boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_boundingNumberEqAleph1Sentence_iff.mpr hb⟩
  · exact ⟨meagreUniformityEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_meagreUniformityEqAleph1Sentence_iff.mpr hn⟩
  · exact ⟨dominatingNumberEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeDominating.mp rfl (satisfies_dominatingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨meagreCoveringEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeCovering.mp rfl ((meagreCoveringEqAleph1Sentence_iff _).mp h)⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.consistentNot, fun h ↦
      hM.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

/-- **Free sequences for all splitting relations of being far are consistent with ZFC** together
with the absence of uncountable `Q`-sets and Souslin trees, `𝔠 = 2^ℵ₁ = ℵ₂`,
`𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`. -/
def cohenFreeSequenceHypothesesConsistentWithZFC :
    ConsistentWithZFC CohenFreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h, _⟩ := exists_witnessed; ⟨h⟩)

end TopologyByExample.Forcing.FarRelationRows
