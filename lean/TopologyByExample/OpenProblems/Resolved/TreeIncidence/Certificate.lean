/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Bridge

/-!
# The joint sentence for incidence and the tree-extension consequences

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open TreeSplit CoherentTree

/-- Joint cardinal arithmetic, partition and incidence principle. -/
def Principle : Prop := Base ∧ In Set.univ

/-- First-order sentence for the joint principle. -/
noncomputable def jointSentence : ZFFormula :=
  .and baseSentence exists_sentence.choose

/-- The conjunction has no free variables. -/
theorem joint_closed : jointSentence.IsSentence := by
  change max baseSentence.freeBound exists_sentence.choose.freeBound = 0
  rw [base_closed, exists_sentence.choose_spec.1]
  rfl

/-- Interpretation in the universe of sets. -/
theorem joint_faithful : Satisfies (Set.univ : Set Z) jointSentence ↔ Principle :=
  and_congr base_faithful (exists_sentence.choose_spec.2 _)

/-- To certify the joint principle it suffices to establish incidence in the
extension by a merging tree over a model of the restricted Martin's axiom. -/
noncomputable def ofExtension
    (h : ∀ (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier)
      (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set Z}
      (hG : IsGeneric (b3SouslinTreePoset S hS hT) G),
      Merging S → MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT) →
      In (N.extend _ hG).carrier) : ConsistentWithZFC Principle where
  sentence := jointSentence
  isSentence := joint_closed
  faithful := joint_faithful
  model := by
    obtain ⟨N, S, hS, hT, G, hG, hm, hMA, hc, hp⟩ := exists_merging_extension.{0}
    exact ⟨N.extend _ hG, satisfies_base N hS hT hG hc hp,
      (exists_sentence.choose_spec.2 _).mpr (h N hS hT hG hm hMA)⟩

end TopologyByExample.Forcing.Incidence
