/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Cover
public import TopologyByExample.Theorems.TriangleGroups.Factors
import TopologyByExample.Theorems.TriangleGroups.Dual.Homology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# First homology of the permuted power bundle

The quotient onto the infinite group of the base proves infinitude.
Perfectness of the semidirect product gives trivial abelianization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open SemidirectProduct

theorem group_infinite : Infinite G := by
  have := Letters.gamma_infinite
  exact Infinite.of_injective (inr (φ := φ)) inr_injective

/-- The fundamental group is the infinite perfect semidirect product. -/
theorem deckGroup : Infinite G ∧ Group.IsPerfect G ∧
    ∀ x : Space, Nonempty (G ≃* FundamentalGroup Space x) :=
  ⟨group_infinite, perfect, fun x ↦ ⟨fundamentalGroup x⟩⟩

theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  obtain ⟨x⟩ := nonempty
  have := h.out x
  have := group_infinite
  have : Finite G := Finite.of_injective _ (fundamentalGroup x).injective
  exact not_finite G

theorem trivial_first : TrivialFirstHomologySpace Space := by
  obtain ⟨x⟩ := nonempty
  have := pathConnected
  have := perfect
  exact Dual.first_homology x (fundamentalGroup x)

assert_standard_axioms deckGroup
assert_standard_axioms trivial_first

end TopologyByExample.TriangleGroups.PermutedPower
