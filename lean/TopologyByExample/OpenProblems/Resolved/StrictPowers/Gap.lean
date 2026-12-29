/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Forcing.Certificates.Sentence

/-!
# Combining the strict power inequality with a second principle

The sentence for the second principle and the strict inequality at the first
uncountable cardinal must hold in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.StrictPowers

open Cardinal Forcing

/-- Certify the conjunction in a model witnessing both hypotheses. -/
theorem joint {R : (K : Set ZFSet.{0}) → [TransitiveModel K] → Prop}
    {P : Prop} (hR : HasSentence R) (hu : R Set.univ ↔ P)
    (h : ∃ M : CTM.{0}, ¬ PowerAleph1EqContinuumIn M.carrier ∧ R M.carrier) :
    Nonempty (ConsistentWithZFC ((2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ ℵ₁ ∧ P)) := by
  obtain ⟨M, hp, hr⟩ := h
  have hw : M.Witnesses (¬ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) :=
    ⟨powerAleph1EqContinuumIndependentOfZFC.consistentNot,
      mt satisfies_powerAleph1EqContinuumSentence_iff.mp hp⟩
  have hg : (¬ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ↔ (2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ ℵ₁ := by
    rw [← two_power_aleph0]
    exact ⟨fun hn ↦ lt_of_le_of_ne
      (power_le_power_left two_ne_zero (aleph0_le_aleph 1)) (Ne.symm hn), fun h ↦ h.ne'⟩
  obtain ⟨hc⟩ := (hw.and (.of_sentence hR hu hr)).consistent
  exact ⟨hc.congr (and_congr_left' hg)⟩

end TopologyByExample.OpenProblems.Resolved.StrictPowers
