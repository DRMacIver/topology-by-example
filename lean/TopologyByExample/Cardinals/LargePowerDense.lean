/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPlateauDense
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lindelöf degree in a separable space of character continuum

The refinement of a subspace of a separable cube at a countable dense
set gives the prescribed Lindelöf degree up to the power set of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Intermediate Lindelöf degree and weight at density ℵ₀ and character continuum. -/
theorem exists_wideDense {μ : Cardinal.{0}} (hμ : 𝔠 < μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, μ, 𝔠, μ] :=
  exists_plateauDense aleph0_le_continuum le_rfl hμ hs

assert_standard_axioms exists_wideDense

end TopologyByExample.Cardinals
