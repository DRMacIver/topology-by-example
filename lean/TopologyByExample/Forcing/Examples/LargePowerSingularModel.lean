/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBridge
public import TopologyByExample.Forcing.Examples.LargePowerSingularExtension
public import TopologyByExample.Forcing.Examples.LargePowerPeakCertificate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A simultaneous model for the branch family and the power inequalities

The countably closed stage which raises the power of ℵ₁ also produces
the family of branches. Its strengthened splitting property survives
the later addition of Cohen reals in the required form. The resulting
model witnesses all four statements together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal

open TopologyByExample.Cardinals ZFFormula

/-- One model realizes the power comparisons and the splitting family. -/
theorem exists_ctm_singular_peak (n : ℕ) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧
      Satisfies N.carrier familySentence :=
  exists_ctm_large_power_peak_with n (AfterCohen (n + 3)) (fun E ↦ Satisfies E familySentence)
    (afterCohen_of_generic (n + 3)) (fun _ h _ ↦ h)

/-- The branch family, the continuum and both upper gaps are jointly consistent. -/
def singularFamilyPeakConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧
      Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω))) where
  sentence := (continuumAtSentence 7).and (powerAleph1GeDoubleSuccSentence.and
    ((.not powerAleph1EqPowerContinuumSentence : ZFFormula).and familySentence))
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeDoubleSuccSentence_univ_iff
      (and_congr satisfies_powerAleph1LtPowerContinuumSentence_univ_iff
        (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)))
  model := exists_ctm_singular_peak.{0} 4

/-- The same model also witnesses the two hypotheses used for the branch construction. -/
def singularFamilyConsistentWithZFC :
    ConsistentWithZFC (Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω)) ∧
      (𝔠 : Cardinal.{0}) = Cardinal.aleph 7) where
  sentence := familySentence.and (continuumAtSentence 7)
  isSentence := rfl
  faithful := and_congr (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)
    (satisfies_continuumAtSentence_univ_iff 7)
  model := by
    obtain ⟨M, hc, _, _, hf⟩ := exists_ctm_singular_peak.{0} 4
    exact ⟨M, hf, hc⟩

assert_standard_axioms singularFamilyPeakConsistentWithZFC
assert_standard_axioms singularFamilyConsistentWithZFC

end TopologyByExample.Forcing.Singular
