/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPlateauPuncture
public import TopologyByExample.Cardinals.LargePowerPlateauAD
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Punctures and duplicates in the cube of weight continuum

The continuum is the largest width of a separable binary cube. At this
width, puncturing selected fibres prescribes weight, and duplicating
subspaces prescribes cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- A duplicate of a subspace of the cube, with one extra summand to
attain the two upper bounds for character and Lindelöf degree. -/
theorem exists_wideDuplicate {μ : Cardinal.{0}} (hμ : 𝔠 ≤ μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, 𝔠, 𝔠, μ] :=
  exists_plateauAD_le aleph0_le_continuum hμ hs

/-- Partial punctures attain every weight strictly above the continuum
up to its power set, with density and Lindelöf degree countable. -/
theorem exists_partialPuncture {μ : Cardinal.{0}} (hμ : 𝔠 < μ)
    (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, 𝔠, 2 ^ (𝔠 : Cardinal.{0})] :=
  exists_plateauPuncture aleph0_le_continuum le_rfl hμ hs

assert_standard_axioms exists_wideDuplicate
assert_standard_axioms exists_partialPuncture

end TopologyByExample.Cardinals
