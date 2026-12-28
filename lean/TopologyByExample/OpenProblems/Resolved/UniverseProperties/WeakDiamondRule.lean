/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.WeakDiamond.Space

/-!
# Topological properties of universes: the rule `X, ~O => ~N`

If `𝔠 < 2 ^ ℵ₁` and there is a Souslin tree, then some perfectly normal countably compact space is
not compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty

/-- Rule `X, ~O => ~N`: if `𝔠 < 2 ^ ℵ₁` and there is a Souslin tree, then some perfectly normal
countably compact space is not compact. -/
theorem X_not_O_imp_not_N (hX : X) (hO : ¬O) : ¬N := fun hN ↦ N_iff_catalogue.mp hN
  (OpenProblems.SubOstaszewski.op4864_of_exists
    (existsCountablyCompactSubOstaszewskiSpace_of_continuum_lt
      (not_not.mp (mt O_iff.mpr hO)) (X_iff.mp hX)))

end TopologyByExample.UniverseRules
