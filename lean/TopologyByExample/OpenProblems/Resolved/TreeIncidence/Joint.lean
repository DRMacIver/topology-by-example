/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.SplitModel
public import TopologyByExample.Axioms.Independence.CH

/-!
# Joint consistency of the cardinal arithmetic and the splitting principle

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.Forcing.TreeSplit

open scoped Cardinal

open CoherentTree TransitiveModel

/-- Cardinal arithmetic and the countable-ordinal partition principle. -/
@[expose] def Base : Prop :=
  Cardinal.continuum.{0} = ℵ_ 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ SplitIn (Set.univ : Set ZFSet.{0})

/-- The fixed sentence for the three tree-extension consequences. -/
@[expose] noncomputable def baseSentence : ZFFormula :=
  .and continuumEqAleph2Sentence (.and powerAleph1EqContinuumSentence exists_sentence.choose)

/-- The base sentence is closed. -/
theorem base_closed : baseSentence.IsSentence := by
  change max continuumEqAleph2Sentence.freeBound
    (max powerAleph1EqContinuumSentence.freeBound exists_sentence.choose.freeBound) = 0
  rw [isSentence_continuumEqAleph2Sentence, isSentence_powerAleph1EqContinuumSentence,
    exists_sentence.choose_spec.1]
  rfl

/-- The base sentence is faithful. -/
theorem base_faithful : Satisfies (Set.univ : Set ZFSet.{0}) baseSentence ↔ Base :=
  and_congr satisfies_continuumEqAleph2Sentence_univ_iff
    (and_congr satisfies_powerAleph1EqContinuumSentence_univ_iff
      (exists_sentence.choose_spec.2 _))

/-- The same extension may be used for additional statements. -/
theorem satisfies_base (N : CTM.{0}) {S : ZFSet.{0}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{0}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (hc : ContinuumEqAleph2In (N.extend _ hG).carrier)
    (hp : PowerAleph1EqContinuumIn (N.extend _ hG).carrier) :
    Satisfies (N.extend _ hG).carrier baseSentence :=
  ⟨satisfies_continuumEqAleph2Sentence_iff.mpr hc,
    satisfies_powerAleph1EqContinuumSentence_iff.mpr hp,
    (exists_sentence.choose_spec.2 _).mpr (splitIn_extension N hS hT hG)⟩

/-- A single tree extension witnesses consistency of all three principles. -/
noncomputable def baseConsistent : ConsistentWithZFC Base where
  sentence := baseSentence
  isSentence := base_closed
  faithful := base_faithful
  model := by
    obtain ⟨N, S, hS, hT, G, hG, -, -, hc, hp⟩ := exists_merging_extension.{0}
    exact ⟨N.extend _ hG, satisfies_base N hS hT hG hc hp⟩

end TopologyByExample.Forcing.TreeSplit
