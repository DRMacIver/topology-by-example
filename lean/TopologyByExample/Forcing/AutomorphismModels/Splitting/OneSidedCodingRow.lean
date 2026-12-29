/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Witnesses
public import TopologyByExample.Forcing.AutomorphismModels.Splitting.QSetStepRows
public import TopologyByExample.Forcing.UniverseSpectrum.TreeSentences.Sentences
import TopologyByExample.Forcing.SequentialModels.QSetSentence

/-!
# Free sequences and an uncountable `Q`-set with small `𝔡`

The models of `SplittingTrees.exists_qSet_automorphismsInduced_steps` give the
consistency of the principles on free sequences and inseparable steps with
an uncountable `Q`-set, no Souslin trees, `𝔡 = ℵ₁` and either value of `non(ℳ)`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.OneSidedCoding

open CardinalCharacteristics SetTheory
open scoped Cardinal

/-- Free sequences for all splitting relations of being far and two classes of steps which no set
separates for all increasing `ω₁`-towers, with an uncountable `Q`-set and without Souslin trees,
together with `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔡 = ℵ₁`. -/
@[expose] def QSetFreeSequenceHypotheses : Prop :=
  ((SplittingFarHasFreeSequence ∧ UnseparatedSteps) ∧
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    dominatingNumber = ℵ₁ ∧ ¬ SuslinLine.ExistsBinarySouslinTree

/-- The hypotheses `QSetFreeSequenceHypotheses` together with `non(ℳ) = ℵ₁`. -/
@[expose] def SmallQSetFreeSequenceHypotheses : Prop :=
  QSetFreeSequenceHypotheses ∧ meagreUniformityNumber = ℵ₁

/-- The hypotheses `QSetFreeSequenceHypotheses` together with `non(ℳ) ≠ ℵ₁`. -/
@[expose] def UniformityQSetFreeSequenceHypotheses : Prop :=
  QSetFreeSequenceHypotheses ∧ ¬ meagreUniformityNumber = ℵ₁

private theorem witnesses_hypotheses {M : CTM.{0}} {n : Bool}
    (hM : (UniverseProfile.withQSet true false false false n false false true).Holds M.carrier)
    (hc : ContinuumEqAleph2In M.carrier) (hfree : SplittingFarHasFreeSequenceIn M.carrier)
    (hsteps : UnseparatedStepsIn M.carrier) : M.Witnesses QSetFreeSequenceHypotheses := by
  have hQ : ExistsQSetIn M.carrier := by
    by_contra h
    exact absurd (hM.noQSet.mpr h) Bool.false_ne_true
  have hd : DominatingNumberEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeDominating.mpr h) Bool.false_ne_true
  exact .and (.and (.and
      (.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
        splittingFarHasFreeSequenceIn_univ_iff hfree)
      (.of_sentence UnseparatedStepsIn.exists_sentence UnseparatedStepsIn.univ_iff hsteps))
      (.of_sentence UniverseProfile.existsQSet_sentence existsQSetIn_univ_iff hQ))
    (.and (.arithmetic hc hQ.powerAleph1EqContinuumIn) (.and
      (.dominating_eq hd) (.noSouslinTree (hM.souslinHypothesis.mp rfl))))

private theorem exists_witness_small :
    ∃ M : CTM.{0}, M.Witnesses SmallQSetFreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, -, hsteps, hp⟩ :=
    SplittingTrees.exists_qSet_automorphismsInduced_steps.{0} false false true
  have hn : MeagreUniformityEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeUniformity.mpr h) (by decide)
  exact ⟨M, (witnesses_hypotheses hM hc (hp rfl).1 hsteps).and (.uniformity_eq hn)⟩

private theorem exists_witness_uniformity :
    ∃ M : CTM.{0}, M.Witnesses UniformityQSetFreeSequenceHypotheses := by
  obtain ⟨M, hM, hc, -, hsteps, hp⟩ :=
    SplittingTrees.exists_qSet_automorphismsInduced_steps.{0} true false true
  exact ⟨M, (witnesses_hypotheses hM hc (hp rfl).1 hsteps).and
    (.uniformity_ne (hM.largeUniformity.mp rfl))⟩

/-- **Free sequences and an uncountable `Q`-set with `𝔡 = non(ℳ) = ℵ₁` are consistent with ZFC**:
all splitting relations of being far have free sequences of length `ω₁`, all increasing `ω₁`-towers
have two classes of steps which no set separates, there is an uncountable `Q`-set, there are no
Souslin trees, `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔡 = non(ℳ) = ℵ₁`. -/
def smallQSetFreeSequenceHypothesesConsistentWithZFC :
    ConsistentWithZFC SmallQSetFreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h⟩ := exists_witness_small; h.consistent)

/-- **Free sequences and an uncountable `Q`-set with `𝔡 = ℵ₁ ≠ non(ℳ)` are consistent with ZFC**:
all splitting relations of being far have free sequences of length `ω₁`, all increasing `ω₁`-towers
have two classes of steps which no set separates, there is an uncountable `Q`-set, there are no
Souslin trees, `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔡 = ℵ₁` and `non(ℳ) ≠ ℵ₁`. -/
def uniformityQSetFreeSequenceHypothesesConsistentWithZFC :
    ConsistentWithZFC UniformityQSetFreeSequenceHypotheses :=
  Classical.choice (let ⟨_, h⟩ := exists_witness_uniformity; h.consistent)

end TopologyByExample.Forcing.OneSidedCoding
