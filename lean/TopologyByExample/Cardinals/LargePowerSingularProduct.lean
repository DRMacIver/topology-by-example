/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularLift
public import TopologyByExample.Cardinals.LargePowerSingularPower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The six cardinal functions of the layered countable power

The first-countable layered space has density and weight equal to its
size. The countable power preserves these values and keeps cellularity
and Lindelöf degree at most ℵ₁, but its cardinality is the countable
power of the number of branches. At ℵ_ω this is a strict increase.
A discrete summand of size ℵ₁ gives exact values for the two bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

open Layers

/-- The countable power realises a jump in size at the first singular cardinal. -/
theorem exists_product {μ : Cardinal.{0}} (f : Family μ) (hc : 𝔠 < μ)
    (hm : μ ≤ aleph Ordinal.omega0) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, μ ^ ℵ₀] := by
  have h := aleph_one_le_continuum.trans hc.le
  have hk := aleph0_le_aleph (1 : Ordinal.{0})
  have := DiscreteCard.infinite hk
  obtain ⟨hcell, hd, hw, hχ, hs⟩ := power_bounds _ (density_eq f h hc hm)
  have hl := power_lindelof h f
  have hle : aleph 1 ≤ μ ^ ℵ₀ :=
    h.trans ((hd.ge.trans (density_le_card _)).trans_eq hs)
  refine ⟨(ℕ → Point (scheme h f)) ⊕ DiscreteCard (aleph 1), inferInstance, inferInstance,
    inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hd, hw, hχ, hs, hl, hle, h,
    DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk,
    DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
    DiscreteCard.character_eq, DiscreteCard.card_eq hk]

assert_standard_axioms exists_product

end TopologyByExample.Cardinals.SingularTests
