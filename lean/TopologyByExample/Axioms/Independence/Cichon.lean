/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.MeagreCovering
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Bridge.MeagreCovering
public import TopologyByExample.Forcing.Bridge.MeagreCoveringSyntax
public import TopologyByExample.Forcing.Bridge.MeagreUniformity
public import TopologyByExample.Forcing.Bridge.MeagreUniformitySyntax
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Sacks.Model

/-!
# Category in the σ-centred models and independence of small uniformity and Luzin sets

Models A and B give opposite answers to the three questions at the same continuum.
The covering and uniformity equations can also be separated from each other by
Cohen forcing and the random algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open CardinalCharacteristics SetTheory
open scoped Cardinal

/-- Some set of at most ℵ₁ reals escapes every countable cover by nowhere dense trees. -/
def meagreUniformityEqAleph1Sentence : ZFFormula :=
  exists_meagreUniformity_sentence.choose

/-- An uncountable set meets every nowhere dense tree body countably. -/
def existsLuzinSetSentence : ZFFormula := ExistsLuzinSetIn.exists_sentence.choose

variable {M : Set ZFSet.{0}} [TransitiveModel M]

theorem satisfies_meagreUniformityEqAleph1Sentence_iff :
    Satisfies M meagreUniformityEqAleph1Sentence ↔ MeagreUniformityEqAleph1In M :=
  exists_meagreUniformity_sentence.choose_spec.2 M

theorem satisfies_existsLuzinSetSentence_iff :
    Satisfies M existsLuzinSetSentence ↔ ExistsLuzinSetIn M :=
  ExistsLuzinSetIn.exists_sentence.choose_spec.2 M

/-- The category covering argument also applies to the models of Martin's axiom
for σ-centred posets with more than ℵ₁ reals, including those with a Souslin tree. -/
theorem martinAxiomSigmaCentredIn_not_chIn_implies_not_meagreCoveringEqAleph1In
    {N : Set ZFSet.{u}} [TransitiveModel N] (h : MartinAxiomSigmaCentredIn N) (hn : ¬CHIn N) :
    ¬MeagreCoveringEqAleph1In N := by
  apply not_meagreCoveringEqAleph1In_of_countable_forcing
  intro P hp D hd hi
  exact h P (isSigmaCentredIn_of_isCountableIn P hp) D hd fun he ↦
    hn (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      hd aleph1In_mem he hi)

/-- The sentence for non(ℳ) = ℵ₁ is independent of ZFC. -/
def meagreUniformityEqAleph1IndependentOfZFC :
    IndependentOfZFC (meagreUniformityNumber = ℵ₁) where
  sentence := meagreUniformityEqAleph1Sentence
  isSentence := exists_meagreUniformity_sentence.choose_spec.1
  faithful := satisfies_meagreUniformityEqAleph1Sentence_iff.trans
    meagreUniformityEqAleph1In_univ_iff
  model := by
    obtain ⟨N, -, -, -, -, -, -, -, -, -, h, -⟩ := exists_ctm_modelB_sacks.{0}
    exact ⟨N, satisfies_meagreUniformityEqAleph1Sentence_iff.mpr h⟩
  model_not := by
    obtain ⟨N, -, -, -, -, -, -, -, h, -⟩ := exists_ctm_modelA_fsRandom.{0}
    exact ⟨N, fun hs ↦ h (satisfies_meagreUniformityEqAleph1Sentence_iff.mp hs)⟩

/-- The sentence asserting that Baire space has a Luzin set is independent of ZFC. -/
def existsLuzinSetIndependentOfZFC : IndependentOfZFC ExistsLuzinSet where
  sentence := existsLuzinSetSentence
  isSentence := ExistsLuzinSetIn.exists_sentence.choose_spec.1
  faithful := satisfies_existsLuzinSetSentence_iff.trans existsLuzinSetIn_univ_iff
  model := by
    obtain ⟨N, -, -, -, -, -, -, -, -, -, -, h, -⟩ := exists_ctm_modelB_sacks.{0}
    exact ⟨N, satisfies_existsLuzinSetSentence_iff.mpr h⟩
  model_not := by
    obtain ⟨N, -, -, -, -, -, -, -, -, h, -⟩ := exists_ctm_modelA_fsRandom.{0}
    exact ⟨N, fun hs ↦ h (satisfies_existsLuzinSetSentence_iff.mp hs)⟩

end TopologyByExample.Forcing
