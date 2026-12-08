/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.ClubGuessingStar
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne

/-!
# Joint consistency certificates

The forcing library decides many of its internal axioms simultaneously in single countable
transitive models (`exists_ctm_model1_L_profile`, `exists_ctm_model4_ma_aleph1_profile`). Combined
with the faithfulness bridges for the continuum hypothesis, diamond and club-guessing-star, this
file certifies two combinations of the Lean propositions as consistent with ZFC, in the sense of
`ConsistentWithZFC`: a conjunction of sentences, each faithful to its proposition in the universe
`ZFSet.{0}`, holds in one countable transitive model of ZFC.

* `model1ConsistentWithZFC`: `𝔠 = ℵ₁`, `OrdinalCombinatorics.Diamond` and
  `OrdinalCombinatorics.ClubGuessingStar` together (the constructible model).
* `model4ConsistentWithZFC`: their three negations together (a model of Martin's axiom for `ℵ₁`
  with `𝔠 = ℵ₂`).

As an illustration of `SplitByConsistentHypotheses`, `cofiniteRightRayCardinalityContinuumSplit`
packages the existing Lean theorems that the cofinite right ray topology on `ω₁ + 1` has
cardinality `𝔠` under the continuum hypothesis and does not without it. As for every split, this
is not a proof that a sentence expressing the conclusion is independent of ZFC: the implications
are theorems of Lean's type theory, not derivations from ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- The constructible model satisfies the sentences for the continuum hypothesis, diamond and
club-guessing-star. -/
theorem exists_ctm_ch_diamond_clubGuessingStar :
    ∃ M : CTM.{0}, Satisfies M.carrier chSentence ∧ Satisfies M.carrier diamondSentence ∧
      Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, _⟩ := exists_ctm_model1_L_profile.{0}
  exact ⟨M, satisfies_chSentence_iff.mpr hCH, satisfies_diamondSentence_iff.mpr hD,
    satisfies_clubGuessingStarSentence_iff.mpr hC⟩

/-- A model of Martin's axiom for `ℵ₁` refutes the sentences for the continuum hypothesis,
diamond and club-guessing-star. -/
theorem exists_ctm_not_ch_not_diamond_not_clubGuessingStar :
    ∃ M : CTM.{0}, ¬ Satisfies M.carrier chSentence ∧ ¬ Satisfies M.carrier diamondSentence ∧
      ¬ Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, _⟩ :=
    exists_ctm_model4_ma_aleph1_profile.{0}
  exact ⟨M, fun hs => hCH (satisfies_chSentence_iff.mp hs),
    fun hs => hD (satisfies_diamondSentence_iff.mp hs),
    fun hs => hC (satisfies_clubGuessingStarSentence_iff.mp hs)⟩

/-- The conjunction of the sentences for the continuum hypothesis, diamond and club-guessing-star,
which in the universe `ZFSet.{0}` says `𝔠 = ℵ₁ ∧ Diamond ∧ ClubGuessingStar`, holds in a countable
transitive model of ZFC (the constructible model). -/
def model1ConsistentWithZFC :
    ConsistentWithZFC
      (Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ Diamond ∧ ClubGuessingStar) :=
  chIndependentOfZFC.toConsistentWithZFC.and
    (diamondIndependentOfZFC.toConsistentWithZFC.and
      clubGuessingStarIndependentOfZFC.toConsistentWithZFC
      (let ⟨M, _, hD, hC⟩ := exists_ctm_ch_diamond_clubGuessingStar; ⟨M, hD, hC⟩))
    exists_ctm_ch_diamond_clubGuessingStar

/-- The conjunction of the negated sentences for the continuum hypothesis, diamond and
club-guessing-star, which in the universe `ZFSet.{0}` says
`¬ 𝔠 = ℵ₁ ∧ ¬ Diamond ∧ ¬ ClubGuessingStar`, holds in a countable transitive model of ZFC (a model
of Martin's axiom for `ℵ₁`). -/
def model4ConsistentWithZFC :
    ConsistentWithZFC
      (¬ Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ ¬ Diamond ∧ ¬ ClubGuessingStar) :=
  chIndependentOfZFC.consistentNot.and
    (diamondIndependentOfZFC.consistentNot.and clubGuessingStarIndependentOfZFC.consistentNot
      (let ⟨M, _, hD, hC⟩ := exists_ctm_not_ch_not_diamond_not_clubGuessingStar; ⟨M, hD, hC⟩))
    exists_ctm_not_ch_not_diamond_not_clubGuessingStar

/-- The cofinite right ray topology on `ω₁ + 1` has cardinality `𝔠` under the continuum
hypothesis (`CofiniteRightRayOmegaOnePlusOne.continuum_of_ch`) and does not have it when the
continuum hypothesis fails (`CofiniteRightRayOmegaOnePlusOne.not_continuum_of_not_ch`); both
hypotheses are certified consistent with ZFC by `chIndependentOfZFC`.

This is not a proof that a sentence expressing the conclusion is independent of ZFC: the two
implications are theorems of Lean's type theory. -/
def cofiniteRightRayCardinalityContinuumSplit :
    SplitByConsistentHypotheses (CardinalityContinuum CofiniteRightRayOmegaOnePlusOne) :=
  .ofIndependent chIndependentOfZFC CofiniteRightRayOmegaOnePlusOne.continuum_of_ch
    CofiniteRightRayOmegaOnePlusOne.not_continuum_of_not_ch

end TopologyByExample.Forcing
