/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Witnesses
public import TopologyByExample.Forcing.SequentialModels.FarRelation
public import TopologyByExample.Forcing.UniverseSpectrum.TreeSentences.Sentences
public import TopologyByExample.Theorems.QSetExtent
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

private theorem exists_witness : ∃ M : CTM.{0}, M.Witnesses FreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, hfree, -⟩ := UniverseProfile.exists_all_large_noTree_free.{0}
  have hp : PowerAleph1EqContinuumIn M.carrier := by
    by_contra h
    exact absurd (hM.largePower.mpr h) (by decide)
  have hs : ¬ SplittingNumberEqAleph1In M.carrier := fun h ↦
    absurd (hM.smallSplitting.mpr h) (by decide)
  exact ⟨M, .and (.and
      (.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
        splittingFarHasFreeSequenceIn_univ_iff hfree)
      (.of_sentence (.not UniverseProfile.existsQSet_sentence) (not_congr existsQSetIn_univ_iff)
        (hM.noQSet.mp rfl)))
    (.and (.arithmetic hc hp) (.and (.splitting_ne hs)
      (.and (.bounding_ne (hM.largeBounding.mp rfl)) (.and (.covering_ne (hM.largeCovering.mp rfl))
        (.noSouslinTree (hM.souslinHypothesis.mp rfl))))))⟩

/-- **Free sequences for all splitting relations of being far are consistent with ZFC**, together
with the absence of uncountable `Q`-sets and Souslin trees, `𝔠 = 2^ℵ₁ = ℵ₂` and the inequalities
`𝔰, 𝔟, cov(ℳ) > ℵ₁`. -/
public def freeSequenceHypothesesConsistentWithZFC : ConsistentWithZFC FreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h⟩ := exists_witness; h.consistent)

end TopologyByExample.Forcing.SequentialModels
