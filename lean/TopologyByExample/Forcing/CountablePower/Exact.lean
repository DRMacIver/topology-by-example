/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.CountablePower.Bound
public import TopologyByExample.Forcing.HighSplitting.BoundCcc
public import TopologyByExample.Forcing.HighSplitting.Certificate

/-!
# Consistency of the exact bound for countable powers

The existence of a high splitting family with `2^ℵ₁ < 2^𝔠` is consistent with the statement that
`κ^ω ≤ κ⁺` for all cardinals `κ` above the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Singular

open TopologyByExample.Cardinals
open scoped Cardinal Ordinal

/-- The continuum is `ℵ₇`, the powers satisfy `ℵ_(ω+2) ≤ 2^ℵ₁ < 2^𝔠`, there is a family of `ℵ_ω`
branches with high splits, and countable powers above the continuum are bounded, consistently. -/
def exactSpectrumConsistentWithZFC :
    ConsistentWithZFC (((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧
      Nonempty (SingularTests.Family (Cardinal.aleph ω))) ∧ CountablePowerBound.{0}) where
  sentence := singularFamilyPeakConsistentWithZFC.sentence.and boundSentence
  isSentence := rfl
  faithful := and_congr singularFamilyPeakConsistentWithZFC.faithful
    satisfies_boundSentence_univ_iff
  model := by
    obtain ⟨N, hc, hp, hlt, hf, hb⟩ := exists_ctm_large_power_peak_with.{0} 4 (AfterCohen 7)
      (fun E ↦ Satisfies E familySentence ∧ Satisfies E boundSentence)
      (afterCohen_of_generic 7) (fun M h ho G hG ↦ ⟨h G hG,
        satisfies_boundSentence_iff.mpr
          (bound_ccc M _ (cohenPoset_hasCCC (alephNatIn_mem 7)) hG ho)⟩)
    exact ⟨N, ⟨hc, hp, hlt, hf⟩, hb⟩

assert_standard_axioms exactSpectrumConsistentWithZFC

end TopologyByExample.Forcing.Singular
