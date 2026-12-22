/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.MeagreCovering
public import TopologyByExample.Forcing.CohenEscape.Bounding
public import TopologyByExample.Forcing.CohenEscape.Bridge
public import TopologyByExample.Forcing.CohenEscape.Model
public import TopologyByExample.Forcing.CohenEscape.Syntax
public import TopologyByExample.Spaces.PoolRothberger
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# A joint Cohen hypothesis for stationary escape and large category covering

The two models agree on large category covering and disagree on escape
from finite tests. The implication to stationary escape for tables and
the application to labelled ladder spaces are separate theorems.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenEscape

open CardinalCharacteristics LabelledLadders
open scoped Cardinal

/-- In the model of Martin's axiom the covering number is still large,
but the bounding number rules out escape even for singleton tests. -/
theorem exists_countermodel :
    ∃ M : CTM.{0}, ¬EscapeIn M.carrier ∧ ¬MeagreCoveringEqAleph1In M.carrier := by
  obtain ⟨M, h⟩ := exists_ctm_martinAxiomAleph1.{0}
  exact ⟨M, fun he ↦ martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In h (bounding he),
    martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In h⟩

/-- Escape alone is independent, with large category covering on both sides. -/
def escapeIndependent : IndependentOfZFC (EscapeIn (Set.univ : Set ZFSet.{0})) where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := exists_sentence.choose_spec.2 Set.univ
  model := by
    obtain ⟨M, h, _⟩ := exists_model.{0}
    exact ⟨M, (exists_sentence.choose_spec.2 M.carrier).mpr h⟩
  model_not := by
    obtain ⟨M, h, _⟩ := exists_countermodel
    exact ⟨M, fun hs ↦ h ((exists_sentence.choose_spec.2 M.carrier).mp hs)⟩

/-- Finite positive tests admit escape on closure points, and more than
ℵ₁ meagre sets are needed to cover Baire space. -/
def Hypothesis : Prop :=
  EscapeIn (Set.univ : Set ZFSet.{0}) ∧ ℵ₁ < meagreCoveringNumber

/-- A single sentence for the two assumptions on the Cohen extension. -/
def sentence : ZFFormula := .and exists_sentence.choose (.not meagreCoveringEqAleph1Sentence)

/-- Interpretation in any transitive model. -/
theorem sentence_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Satisfies M sentence ↔ EscapeIn M ∧ ¬MeagreCoveringEqAleph1In M :=
  and_congr (exists_sentence.choose_spec.2 M) (not_congr (meagreCoveringEqAleph1Sentence_iff M))

/-- The conjunction holds in the Cohen extension and fails under CH. -/
def independent : IndependentOfZFC Hypothesis where
  sentence := sentence
  isSentence := by
    have h := exists_sentence.choose_spec.1
    have h' := exists_meagreCovering_sentence.choose_spec.1
    change max exists_sentence.choose.freeBound exists_meagreCovering_sentence.choose.freeBound = 0
    rw [h, h']
    rfl
  faithful := (sentence_iff Set.univ).trans (and_congr Iff.rfl
    ((not_congr meagreCoveringEqAleph1In_univ_iff).trans
      ⟨fun hn ↦ lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm hn),
        fun h ↦ h.ne'⟩))
  model := by
    obtain ⟨M, h⟩ := exists_model.{0}
    exact ⟨M, (sentence_iff M.carrier).mpr h⟩
  model_not := by
    obtain ⟨M, h⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨M, fun hs ↦ hs.2 (meagreCoveringSentence_of_ch h)⟩

/-- The joint hypothesis supplies every premise of the single-selection example. -/
theorem consequences (h : Hypothesis) :
    StationaryEscape ∧ boundingNumber = ℵ₁ ∧ ℵ₁ < dominatingNumber ∧ ℵ₁ < meagreCoveringNumber :=
  ⟨stationaryEscape h.1, (stationaryEscape h.1).bounding,
    h.2.trans_le meagreCoveringNumber_le_dominatingNumber, h.2⟩

/-- Both sets of hypotheses give a large covering number of category.
They give opposite answers for the example of size and compact cofinality ℵ₁.
The two consistency certificates apply to the hypotheses. -/
def smallCounterexampleSplit : SplitByConsistentHypotheses SmallCounterexample where
  pos := Hypothesis
  neg := SetTheory.MartinsAxiomKappa ℵ₁
  posConsistent := independent.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos h := (stationaryEscape h.1).smallCounterexample h.2
  not_of_neg h := (ma_exclusion h).2

end TopologyByExample.Forcing.CohenEscape
