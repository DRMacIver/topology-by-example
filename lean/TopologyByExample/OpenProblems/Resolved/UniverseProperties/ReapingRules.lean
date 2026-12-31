/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.NullRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.MillerCardinals
import TopologyByExample.Theorems.UniverseProperties.SupportedSplittingNumber

/-!
# Maximal reaping number and Miller reaping

Miller reaping says that the reaping number is `ℵ₁`. When the reaping number equals
the continuum, this is equivalent to CH. The converse implication from failure of
Miller reaping to maximality of the reaping number holds if the continuum is `ℵ₂`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics SelectionPrinciples UniverseProperty

/-- A maximal reaping number rules out Miller reaping when CH fails. -/
theorem RC_and_not_BN_imp_not_MR (hr : reapingNumber = 𝔠) (h : ¬ BN) : ¬ MR :=
  fun hm ↦ h (BN_iff.mpr (hr.symm.trans (millerReaping_iff.mp hm)))

/-- Outside CH, splitting reals with supports rule out Miller reaping. -/
theorem LS_and_not_BN_imp_not_MR (hs : LS) (h : ¬ BN) : ¬ MR :=
  RC_and_not_BN_imp_not_MR (SplittingCompacta.SupportedSplitting.reapingNumber_eq hs) h

/-- If `𝔠 = ℵ₂` and Miller reaping fails, the reaping number is maximal. -/
theorem C2_and_not_MR_imp_RC (hc : C2) (h : ¬ MR) : reapingNumber = 𝔠 :=
  le_antisymm reapingNumber_le_continuum (hc.le.trans
    (aleph_two_le (aleph_one_le_reapingNumber.lt_of_ne' (mt millerReaping_iff.mpr h))))

/-- A maximal bounding number gives a maximal reaping number. -/
theorem BE_imp_RC (h : BE) : reapingNumber = 𝔠 :=
  le_antisymm reapingNumber_le_continuum (h.ge.trans boundingNumber_le_reapingNumber)

/-- A maximal covering number of the null ideal gives a maximal reaping number. -/
theorem NE_imp_RC (h : NE) : reapingNumber = 𝔠 :=
  le_antisymm reapingNumber_le_continuum (h.ge.trans nullCoveringNumber_le_reapingNumber)

assert_standard_axioms LS_and_not_BN_imp_not_MR

end TopologyByExample.UniversePrinciple
