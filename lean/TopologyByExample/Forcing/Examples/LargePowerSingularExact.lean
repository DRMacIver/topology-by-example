/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBoundCcc
public import TopologyByExample.Forcing.Examples.LargePowerSingularBoundSentence
public import TopologyByExample.Forcing.Examples.LargePowerSingularModel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The countable power bound holds in the same model as the splitting family

The first two forcings add no countable sequences of ordinals. In the last
extension, each sequence of ordinals is contained in a countable set in the
previous model. This gives the countable power bound above the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

/-- Joint model certificate for the positive hypotheses of the 2822 profiles
and the arithmetic obstruction to every remaining profile. -/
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
