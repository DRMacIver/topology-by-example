/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.Forcing.AlphaModels.TowerHitting
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Topological properties of universes: small normal compact spaces and `α`-spaces

The rule `C => ~Al`, for the lists in `notes/forcing/universe-principles.yaml`. If every `α₂` space
is `α₁` then `𝔱 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule `C => ~Al`. -/
theorem C_imp_not_Al (h : C) : ¬Al := fun hAl ↦
  let ⟨X, _, _, h2, h1⟩ := Alpha.exists_two_not_one_of_lt_towerNumber (C_iff.mp h)
  h1 (hAl X h2)

end TopologyByExample.UniversePrinciple
