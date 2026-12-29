/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TightnessRules
import TopologyByExample.Theorems.CountableSpread.Perfect
import TopologyByExample.Theorems.Separation

/-!
# From K and L to hereditary Lindelöfness at countable spread

By L every compact Hausdorff space of countable spread is hereditarily
separable. Now K makes it perfectly normal. The sequential compactness
conclusion follows when separable completely normal compacta have
countable spread, in particular when the power set of ω₁ is larger than
the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Together K and L imply the conclusion of Szentmiklóssy's theorem. -/
theorem K_and_L_imp_SZ (hk : K) (hl : L) : SZ := by
  intro Y _ _ _ _ _
  have := CountableSpread.hereditarilySeparable_of_perfectlyNormal_separable hl (X := Y)
  have := hk Y
  exact hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

/-- With the power gap, K and L suffice for sequential compactness of completely
normal compact Hausdorff spaces. -/
theorem X_and_K_and_L_imp_B (hx : X) (hk : K) (hl : L) : B :=
  SR_and_SZ_imp_B (X_imp_SR hx) (K_and_L_imp_SZ hk hl)

end TopologyByExample.UniversePrinciple
