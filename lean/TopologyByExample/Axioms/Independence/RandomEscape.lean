/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CohenEscape
public import TopologyByExample.Forcing.Bridge.MeagreUniformity
public import TopologyByExample.Forcing.Bridge.MeagreUniformitySyntax
public import TopologyByExample.Forcing.RandomEscape.Model
import TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# Finite observations with both category invariants large

The joint hypothesis gives the single-selection example at ℵ₁ and
excludes Luzin sets. A model of Martin's axiom has the same strict
category inequalities and fails the escape condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

open CardinalCharacteristics LabelledLadders
open scoped Cardinal

/-- The escape hypothesis with both category invariants above ℵ₁. -/
def Hypothesis : Prop := CohenEscape.Hypothesis ∧ ℵ₁ < meagreUniformityNumber

/-- One sentence asserting the three properties. -/
def sentence : ZFFormula := .and CohenEscape.sentence (.not exists_meagreUniformity_sentence.choose)

/-- Interpretation of the joint sentence in any transitive model. -/
theorem sentence_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Satisfies M sentence ↔ (CohenEscape.EscapeIn M ∧ ¬MeagreCoveringEqAleph1In M) ∧
      ¬MeagreUniformityEqAleph1In M :=
  and_congr (CohenEscape.sentence_iff M)
    (not_congr (exists_meagreUniformity_sentence.choose_spec.2 M))

/-- Martin's axiom makes both category invariants large while precluding escape. -/
theorem exists_countermodel :
    ∃ N : CTM.{0}, ¬CohenEscape.EscapeIn N.carrier ∧ ¬MeagreCoveringEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨N, h⟩ := exists_ctm_martinAxiomAleph1.{0}
  have hn := martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In h
  exact ⟨N, fun he ↦ hn (CohenEscape.bounding he),
    martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In h,
    fun hu ↦ hn (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hu)⟩

/-- The two strict category inequalities hold on both sides of this independence result. -/
def independent : IndependentOfZFC Hypothesis where
  sentence := sentence
  isSentence := by
    have h : CohenEscape.sentence.IsSentence := CohenEscape.independent.isSentence
    have h' := exists_meagreUniformity_sentence.choose_spec.1
    change max CohenEscape.sentence.freeBound exists_meagreUniformity_sentence.choose.freeBound = 0
    rw [h, h']
    rfl
  faithful := and_congr CohenEscape.independent.faithful
    (((not_congr (exists_meagreUniformity_sentence.choose_spec.2 Set.univ)).trans
      (not_congr meagreUniformityEqAleph1In_univ_iff)).trans
        ⟨fun hn ↦ lt_of_le_of_ne aleph_one_le_meagreUniformityNumber (Ne.symm hn),
          fun h ↦ h.ne'⟩)
  model := by
    obtain ⟨N, he, _, _, _, _, hc, _, _, hu, _⟩ := exists_model.{0}
    exact ⟨N, (sentence_iff N.carrier).mpr ⟨⟨he, hc⟩, hu⟩⟩
  model_not := by
    obtain ⟨N, he, _⟩ := exists_countermodel
    exact ⟨N, fun hs ↦ he ((sentence_iff N.carrier).mp hs).1.1⟩

/-- The sharp single-selection counterexample follows even with no Luzin set. -/
theorem consequences (h : Hypothesis) :
    SmallCounterexample ∧ ¬SetTheory.ExistsLuzinSet ∧ boundingNumber = ℵ₁ ∧
      ℵ₁ < dominatingNumber := by
  obtain ⟨he, hb, hd, hc⟩ := CohenEscape.consequences h.1
  exact ⟨he.smallCounterexample hc,
    fun hl ↦ h.2.ne' (SetTheory.existsLuzinSet_implies_meagreUniformityNumber_eq_aleph_one hl),
    hb, hd⟩

end TopologyByExample.Forcing.RandomEscape
