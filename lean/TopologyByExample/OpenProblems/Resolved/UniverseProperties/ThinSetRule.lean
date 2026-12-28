/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.ThinSets.Principle
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ThinSets.Normality

/-!
# A thin set criterion for perfect normality

Hereditary separability gives the countable tightness needed to apply the
sequentiality hypothesis. The Hurewicz principle supplies the cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty

/-- Rule `A, Hu, TI ⇒ K`. -/
theorem A_and_Hu_and_TI_imp_K (ha : A) (hb : Hu) (ht : ThinSetPrinciple) : K := by
  intro X _ _ _ _
  have := ha X ‹_› ‹_› CompactHausdorff.hereditarilySeparable_countablyTight
  exact perfectlyNormalSpace_of_thinSetPrinciple (Hu_iff.mp hb) ht

assert_standard_axioms A_and_Hu_and_TI_imp_K

end TopologyByExample.UniverseRules
