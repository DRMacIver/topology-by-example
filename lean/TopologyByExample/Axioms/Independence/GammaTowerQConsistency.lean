/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GammaTowerQSyntax
public import TopologyByExample.Forcing.GammaTowerQBridge
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Forcing.Universe.QSet
public import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Consistency of the Q-set obstruction when the two powers agree

Use the model with no uncountable Q-set and equal powers of ℵ₀ and ℵ₁.
For the opposite direction, Martin's axiom at ℵ₁ supplies a Q-set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.LargeQ

open GammaTowers Cardinal

/-- The uncountable Q-set hypothesis has models on both sides. -/
def independent : IndependentOfZFC GammaTowers.LargeQ where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans univ_iff
  model := by
    obtain ⟨M, h⟩ := exists_ctm_martinAxiomAleph1.{0}
    exact ⟨M, (exists_sentence.choose_spec.2 _).mpr (existsQSetIn_of_martinAxiomAleph1In h)⟩
  model_not := by
    obtain ⟨M, _, h, _⟩ := exists_ctm_noSouslin_noQSet_cohen.{0}
    exact ⟨M, fun h' ↦ h ((exists_sentence.choose_spec.2 _).mp h')⟩

/-- Equality of the two powers does not force an uncountable Q-set. -/
def equalPowers : ConsistentWithZFC
    (2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧ ¬ GammaTowers.LargeQ) :=
  powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC.and independent.consistentNot (by
    obtain ⟨M, _, h, _, _, _, hp⟩ := exists_ctm_noSouslin_noQSet_cohen.{0}
    exact ⟨M, satisfies_powerAleph1EqContinuumSentence_iff.mpr hp,
      fun h' ↦ h ((exists_sentence.choose_spec.2 _).mp h')⟩)

theorem consistency : Nonempty (ConsistentWithZFC
    (2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧ ¬ GammaTowers.LargeQ)) := ⟨equalPowers⟩

end TopologyByExample.Forcing.LargeQ
