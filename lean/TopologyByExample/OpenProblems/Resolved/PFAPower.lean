/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Axioms.Independence.CH

/-!
# The Proper Forcing Axiom with the power of the first uncountable cardinal

The two cardinal equalities come from the same proper iteration that
gives PFA. Keeping the three sentences together allows a recursion
through all subsets of the first uncountable ordinal with at most
ℵ₁ earlier choices at each stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open scoped Cardinal

namespace TopologyByExample.Forcing

/-- Relative to a supercompact cardinal, PFA can hold with 2^ℵ₁ = 𝔠 = ℵ₂. -/
@[expose] public noncomputable def pfaPowerConsistentRelativeToSupercompact :
    ConsistentRelativeToSupercompact
      (SetTheory.PFA ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ 𝔠 = Cardinal.aleph 2) where
  sentence := .and pfaSentence (.and powerAleph1EqContinuumSentence continuumEqAleph2Sentence)
  isSentence := by
    change max _ (max _ _) = 0
    rw [isSentence_pfaSentence, isSentence_powerAleph1EqContinuumSentence,
      isSentence_continuumEqAleph2Sentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    (and_congr satisfies_powerAleph1EqContinuumSentence_univ_iff
      satisfies_continuumEqAleph2Sentence_univ_iff)
  model := by
    intro M κ hκ
    obtain ⟨N, -, hp, -, -, hc, ht, -⟩ := exists_ctm_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_powerAleph1EqContinuumSentence_iff.mpr ht,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩

end TopologyByExample.Forcing
