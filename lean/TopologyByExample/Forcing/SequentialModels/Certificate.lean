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
public import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Forcing.SequentialModels.FarRelationIn
import TopologyByExample.Forcing.SequentialModels.FreeRow
import TopologyByExample.Forcing.SequentialModels.QSetSentence

/-!
# Consistency of free sequences for all splitting relations

One closed sentence, true in a countable transitive model of ZFC, says that every splitting
relation of being far has a free sequence of length `ω₁`, that there are no uncountable `Q`-set and
no Souslin tree, that `𝔠 = 2^ℵ₁ = ℵ₂`, and that the splitting number, the bounding number and the
covering number of the meagre ideal are greater than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.SequentialModels

open CardinalCharacteristics SetTheory
open scoped Cardinal

/-- Free sequences for all splitting relations of being far, without uncountable `Q`-sets and
Souslin trees, together with cardinal arithmetic and large cardinal characteristics. -/
@[expose] public def FreeSequenceHypotheses : Prop :=
  (SplittingFarHasFreeSequence ∧ ¬ ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    splittingNumber ≠ ℵ₁ ∧ boundingNumber ≠ ℵ₁ ∧ meagreCoveringNumber ≠ ℵ₁ ∧
    ¬ SuslinLine.ExistsBinarySouslinTree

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

private theorem exists_witnessed : ∃ M : CTM.{0}, Witnessed M FreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, hfree, -⟩ := UniverseProfile.exists_all_large_noTree_free.{0}
  have hp : PowerAleph1EqContinuumIn M.carrier := by
    by_contra h
    exact absurd (hM.largePower.mpr h) (by decide)
  have hs : ¬ SplittingNumberEqAleph1In M.carrier := fun h ↦
    absurd (hM.smallSplitting.mpr h) (by decide)
  refine ⟨M, Witnessed.and (Witnessed.and
      (.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
        splittingFarHasFreeSequenceIn_univ_iff hfree)
      (.of_sentence not_existsQSetIn_sentence (not_congr existsQSetIn_univ_iff)
        (hM.noQSet.mp rfl)))
    (Witnessed.and (Witnessed.and ?_ ?_) (Witnessed.and ?_ (Witnessed.and ?_
      (Witnessed.and ?_ ?_))))⟩
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  · exact ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩
  · exact ⟨splittingNumberEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hs (satisfies_splittingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨boundingNumberEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeBounding.mp rfl (satisfies_boundingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨meagreCoveringEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeCovering.mp rfl ((meagreCoveringEqAleph1Sentence_iff _).mp h)⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.consistentNot, fun h ↦
      hM.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

/-- **Free sequences for all splitting relations of being far are consistent with ZFC**, together
with the absence of uncountable `Q`-sets and Souslin trees, `𝔠 = 2^ℵ₁ = ℵ₂` and the inequalities
`𝔰, 𝔟, cov(ℳ) > ℵ₁`. -/
public def freeSequenceHypothesesConsistentWithZFC : ConsistentWithZFC FreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h, _⟩ := exists_witnessed; ⟨h⟩)

end TopologyByExample.Forcing.SequentialModels
