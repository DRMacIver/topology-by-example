/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Duplicates of subspaces of a cube

A prescribed number of vertices gives a duplicate with the same cellularity.
Its Lindelöf degree and character are bounded by the width of the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

/-- A duplicate of a subspace of the cube, with one extra summand to
attain the two upper bounds for character and Lindelöf degree. -/
theorem exists_plateauAD_le {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ)
    (hμ : θ ≤ μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, θ, θ, μ] := by
  have : Infinite (CantorCube θ) := CantorCube.infinite hθ
  have hmk : μ ≤ #(CantorCube θ) := by
    rw [← card_eq_mk, CantorCube.card_eq hθ]
    exact hs
  obtain ⟨S, hS⟩ := Cardinal.le_mk_iff_exists_set.mp hmk
  have : Infinite S := aleph0_le_mk_iff.mp (hS.symm ▸ hθ.trans hμ)
  have : Infinite (AlexandroffDup S) := AlexandroffDup.infinite
  have hpow := (cantor θ).le
  have : Infinite (KatetovDenseSub θ θ) := KatetovDenseSub.infinite hθ le_rfl hpow
  have hcard : card S = μ := (card_eq_mk S).trans hS
  have hw := (weight_subtype_le S).trans (CantorCube.weight_eq hθ).le
  have hL := (lindelofDegree_le_weight S).trans hw
  have hχ := (character_le_weight S).trans hw
  refine ⟨AlexandroffDup S ⊕ KatetovDenseSub θ θ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hθ le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
    AlexandroffDup.weight_eq, AlexandroffDup.lindelofDegree_eq, AlexandroffDup.character_eq,
    AlexandroffDup.card_eq, hcard, hμ, hw.trans hμ, hL, hχ, hθ.trans hμ]

/-- The duplicate profile for a subspace larger than the width of a separable cube. -/
theorem exists_plateauAD {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (_hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, θ, θ, μ] :=
  exists_plateauAD_le hθ hμ.le hs

assert_standard_axioms exists_plateauAD

end TopologyByExample.Cardinals
