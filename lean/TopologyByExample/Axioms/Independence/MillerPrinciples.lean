/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Bridge.MeagreCovering
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesSentence
public import TopologyByExample.Forcing.Miller.Category
public import TopologyByExample.Forcing.Miller.Model

/-!
# Independence of the joint Miller principles

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open SelectionPrinciples

/-- Reaping and approximation give 𝔟 = ℵ₁ < 𝔡. -/
theorem millerPrinciples_cardinals (h : MillerPrinciples) :
    CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 ∧
      Cardinal.aleph 1 < CardinalCharacteristics.dominatingNumber := by
  have hM := (millerPrinciplesSentence_iff Set.univ).mp
    (millerPrinciplesSentence_univ_iff.mpr h)
  have hb := boundingNumberEqAleph1In_univ_iff.mp hM.1.boundingNumberEqAleph1In
  refine ⟨hb, lt_of_le_of_ne (hb ▸ CardinalCharacteristics.boundingNumber_le_dominatingNumber) ?_⟩
  exact fun he ↦ hM.2.2.not_dominatingNumberEqAleph1In
    (dominatingNumberEqAleph1In_univ_iff.mpr he.symm)

/-- The reaping part of the joint principles gives a small cover by meagre sets. -/
theorem millerPrinciples_meagreCoveringNumber (h : MillerPrinciples) :
    CardinalCharacteristics.meagreCoveringNumber = Cardinal.aleph 1 := by
  have hM := (millerPrinciplesSentence_iff Set.univ).mp
    (millerPrinciplesSentence_univ_iff.mpr h)
  exact meagreCoveringEqAleph1In_univ_iff.mp hM.1.meagreCoveringEqAleph1In

/-- The Miller extension satisfies the conjunction, while in a model
of CH even approximation alone fails. -/
def millerPrinciplesIndependentOfZFC : IndependentOfZFC MillerPrinciples where
  sentence := millerPrinciplesSentence
  isSentence := isSentence_millerPrinciplesSentence
  faithful := millerPrinciplesSentence_univ_iff
  model := by
    obtain ⟨N, hN⟩ := exists_ctm_millerPrinciples.{0}
    exact ⟨N, (millerPrinciplesSentence_iff N.carrier).mpr hN⟩
  model_not := by
    obtain ⟨N, hCH⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨N, fun h ↦ ((millerPrinciplesSentence_iff N.carrier).mp h).2.2.not_chIn hCH⟩

end TopologyByExample.Forcing
