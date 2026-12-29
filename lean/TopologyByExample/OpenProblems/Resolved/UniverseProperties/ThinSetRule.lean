/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.FreeOrBounded.Separable
public import TopologyByExample.Theorems.ThinSets.Principle
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ThinSets.Free
import TopologyByExample.Theorems.ThinSets.Normality
import TopologyByExample.Theorems.ThinSets.Perfect

/-!
# Thin set criteria for perfect normality and free sets

Hereditary separability gives the countable tightness needed to apply the
sequentiality hypothesis. The Hurewicz principle supplies the cardinal bound.
With large tower number one can dispense with sequentiality and also obtain
free sets or finite bounds for arbitrary relations.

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

/-- Rule `C, TI ⇒ K`. -/
theorem C_and_TI_imp_K (hc : C) (hti : ThinSetPrinciple) : K := by
  intro X _ _ _ _
  exact perfectlyNormalSpace_of_lt_towerNumber_thinSetPrinciple (C_iff.mp hc) hti

/-- Rule `C, TI ⇒ FB`. -/
theorem C_and_TI_imp_FB (hc : C) (hti : ThinSetPrinciple) :
    OrdinalCombinatorics.FreeOrBounded :=
  ThinSets.freeOrBounded_of_lt_towerNumber (C_iff.mp hc) hti

assert_standard_axioms C_and_TI_imp_K
assert_standard_axioms C_and_TI_imp_FB

end TopologyByExample.UniverseRules
