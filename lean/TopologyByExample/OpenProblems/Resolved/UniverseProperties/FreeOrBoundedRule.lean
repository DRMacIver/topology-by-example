/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.HereditaryRows.Principle

/-!
# Separable perfectly normal compacta from free or bounded sets

* `FreeOrBounded_imp_L`: if for each relation on `ω₁` there is an uncountable set which is free or
  all of whose finite subsets have upper bounds, then perfectly normal compact Hausdorff spaces are
  separable.
* `freeOrBoundedIn_univ_imp_L`: the same for the internal form in the universe of all sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- The principle of free or bounded sets implies `L`. -/
theorem FreeOrBounded_imp_L (h : OrdinalCombinatorics.FreeOrBounded) : L :=
  fun _ _ _ _ _ ↦ h.separableSpace_of_perfectlyNormal

/-- The internal form of the principle in the universe implies `L`. -/
theorem freeOrBoundedIn_univ_imp_L (h : Forcing.FreeOrBoundedIn (Set.univ : Set ZFSet.{0})) : L :=
  FreeOrBounded_imp_L h.freeOrBounded

end TopologyByExample.UniversePrinciple
