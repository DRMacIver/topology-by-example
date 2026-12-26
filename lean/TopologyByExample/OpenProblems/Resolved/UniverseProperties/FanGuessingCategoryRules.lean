/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FanGuessingPrinciple
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.FanGuessing.Category

/-!
# Topological properties of universes: fan guessing and category

The rules `FG => ~R` and `FG => ~M` for the fan guessing principle `FG`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniversePrinciple UniverseProperty

/-- Rule `FG => ~R`: the fan guessing principle implies `cov(ℳ) = ℵ₁`. -/
theorem FG_imp_not_R (h : FG) : ¬R := fun hR ↦
  (R_iff.mp hR).ne' (Capturing.FanGuessing.meagreCoveringNumber_eq h)

/-- Rule `FG => ~M`: the fan guessing principle implies `non(ℳ) = ℵ₁`. -/
theorem FG_imp_not_M (h : FG) : ¬M := fun hM ↦
  (M_iff.mp hM).ne' (Capturing.FanGuessing.meagreUniformityNumber_eq h)

end TopologyByExample.UniverseRules
