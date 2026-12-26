/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BorelConjecture
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Forcing.BoundedLocalization.Internal
import TopologyByExample.Forcing.Sacks.Cardinals
import TopologyByExample.Forcing.BoundedLocalization.Models

/-!
# Consistency of bounded localisation without the continuum hypothesis

Bounded localisation by `ℵ₁` slaloms holds together with the failure of the continuum hypothesis
in the Sacks model, and together with Borel's conjecture in the Laver model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open Cardinal ProperPreservation

/-- A closed sentence for bounded localisation by `ℵ₁` slaloms. -/
def boundedLocalizationSentence : ZFFormula := BoundedLocalizationIn.exists_sentence.choose

theorem boundedLocalizationSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N boundedLocalizationSentence ↔ BoundedLocalizationIn N :=
  BoundedLocalizationIn.exists_sentence.choose_spec.2 N

/-- Bounded localisation holds without the continuum hypothesis in the Sacks model. -/
theorem exists_ctm_boundedLocalization_not_ch :
    ∃ N : CTM.{0}, BoundedLocalizationIn N.carrier ∧ ¬CHIn N.carrier := by
  obtain ⟨M, -, hGCH, -, -⟩ := exists_ctm_constructible.{0}
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, boundedLocalizationIn_sacks (gchIn_implies_chIn hGCH) hG,
    (sacksIter_cardinals M hGCH hG).1⟩

/-- Bounded localisation and Borel's conjecture hold in the Laver model. -/
theorem exists_ctm_boundedLocalization_borel :
    ∃ N : CTM.{0}, BoundedLocalizationIn N.carrier ∧ BorelIn N.carrier := by
  obtain ⟨M, -, hGCH, -, -⟩ := exists_ctm_constructible.{0}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, boundedLocalizationIn_laver hCH hG, borelIn_laver M hCH hG⟩

/-- Bounded localisation by `ℵ₁` slaloms is consistent with ZFC. -/
def boundedLocalizationConsistent : ConsistentWithZFC SetTheory.BoundedLocalization where
  sentence := boundedLocalizationSentence
  isSentence := BoundedLocalizationIn.exists_sentence.choose_spec.1
  faithful := (boundedLocalizationSentence_iff Set.univ).trans BoundedLocalizationIn.univ_iff
  model := by
    obtain ⟨N, hN, -⟩ := exists_ctm_boundedLocalization_not_ch
    exact ⟨N, (boundedLocalizationSentence_iff N.carrier).mpr hN⟩

/-- Bounded localisation by `ℵ₁` slaloms is consistent with the failure of the continuum
hypothesis. -/
def boundedLocalizationNotCHConsistent :
    ConsistentWithZFC (SetTheory.BoundedLocalization ∧ ¬continuum.{0} = ℵ₁) :=
  boundedLocalizationConsistent.and chIndependentOfZFC.consistentNot <| by
    obtain ⟨N, hN, hCH⟩ := exists_ctm_boundedLocalization_not_ch
    exact ⟨N, (boundedLocalizationSentence_iff N.carrier).mpr hN,
      fun h ↦ hCH (satisfies_chSentence_iff.mp h)⟩

/-- Bounded localisation by `ℵ₁` slaloms is consistent with Borel's conjecture. -/
def boundedLocalizationBorelConsistent :
    ConsistentWithZFC (SetTheory.BoundedLocalization ∧ SelectionPrinciples.BorelConjecture) :=
  boundedLocalizationConsistent.and borelConjectureConsistent <| by
    obtain ⟨N, hN, hB⟩ := exists_ctm_boundedLocalization_borel
    exact ⟨N, (boundedLocalizationSentence_iff N.carrier).mpr hN,
      (borelConjectureSentence_iff N.carrier).mpr hB⟩

end TopologyByExample.Forcing
