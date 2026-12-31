/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ConeRules
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.UniverseProperties.PrefixCodes

/-!
# Normal first countable spaces and unpredictability

When the bounding number exceeds the first uncountable cardinal,
prediction on a club leads to prediction at every height.
Attaching each height to its sequence of finite words gives the
obstruction to disjoint neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty UniversePrinciple

/-- If normal first countable `T₁` spaces separate closed discrete sets
of size `ℵ₁` and the bounding number exceeds `ℵ₁`, then countable codes
cannot predict every subset of a stationary set. -/
theorem F_and_Hu_imp_not_UC (hf : F) (hb : Hu) : ¬UC := by
  intro hu
  obtain ⟨E, w, hw, ha, hn⟩ :=
    CoherentNormality.Prefix.exists_system (Hu_iff.mp hb) hu
  exact hn (ConeSpaces.exists_injective_selection_of_cwh (F_iff_catalogue.mp hf) hw
    (ConeSpaces.normal_ladderSpace_of_binary ha))

/-- Under the same hypotheses every completely normal Corson compactum is
hereditarily paracompact. -/
theorem F_and_Hu_imp_Hp (hf : F) (hb : Hu) : Hp :=
  not_UC_imp_Hp (F_and_Hu_imp_not_UC hf hb)

assert_standard_axioms F_and_Hu_imp_not_UC
assert_standard_axioms F_and_Hu_imp_Hp

end TopologyByExample.UniverseRules
