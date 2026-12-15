/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularArithmetic
public import TopologyByExample.Cardinals.LargePowerSingularScheme
public import TopologyByExample.Cardinals.LargePowerLayerSpaceRank
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The layered space from a family with small levels

When the number of branches is greater than continuum and at most ℵ_ω,
the first-countable bound on cardinality gives the density exactly. A
discrete summand of size ℵ₁ pins down cellularity and Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

open Layers

variable {μ : Cardinal.{0}}

theorem density_eq (f : Family μ) (h : aleph 1 ≤ μ) (hc : 𝔠 < μ)
    (hm : μ ≤ aleph Ordinal.omega0) : density (Point (scheme h f)) = μ := by
  exact (density_eq_card_of_le_alephOmega _ (Point.character_eq (scheme h f))
    (hc.trans_eq (Point.card_eq _).symm) ((Point.card_eq _).le.trans hm)).trans (Point.card_eq _)

/-- First-countable spaces with cellularity and Lindelöf degree ℵ₁ and
density, weight and size all equal to the number of branches. -/
theorem exists_base (f : Family μ) (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, μ] := by
  have h := aleph_one_le_continuum.trans hc.le
  have := DiscreteCard.infinite (aleph0_le_aleph (1 : Ordinal.{0}))
  exact ⟨Point (scheme h f) ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, vec _ (density_eq f h hc hm)⟩

assert_standard_axioms exists_base

end TopologyByExample.Cardinals.SingularTests
