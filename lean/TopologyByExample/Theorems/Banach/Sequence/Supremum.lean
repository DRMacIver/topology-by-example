/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.SupremumLower
public import TopologyByExample.Cardinals.Inequalities

/-!
# Exact density of bounded families

A metric space of density κ has cardinality at most κ to the
power ℵ₀. For infinitely many coordinates this gives the same
upper bound as the separated families give from below.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinal Cardinals
open scoped ENNReal ZeroAtInfty lp

universe u v w z

variable (I : Type u) [Infinite I] (E : Type v) [NormedAddCommGroup E] [NormedSpace ℝ E]
  [Nontrivial E]

/-- In an infinite power with the supremum norm the density is
exponential in the number of coordinates. -/
theorem density_lInfty :
    density ℓ^∞(I, E) = lift.{u} (density E) ^ lift.{v} #I := by
  apply le_antisymm _ (density_lInfty_ge I)
  have h : ℵ₀ ≤ lift.{v} #I := aleph0_le_lift.mpr (aleph0_le_mk I)
  have hm : #E ≤ density E ^ ℵ₀ := by
    have ha := (mk_le_card E).trans (card_le_density_pow_character E)
    rwa [character_eq_aleph0_iff.mpr (inferInstance : FirstCountableTopology E)] at ha
  have hle : #ℓ^∞(I, E) ≤ #(I → E) :=
    mk_le_of_injective (show Injective (fun f : ℓ^∞(I, E) ↦ (f : I → E)) from
      fun _ _ h ↦ lp.ext h)
  have hi : ℵ₀ ≤ #ℓ^∞(I, E) := by
    classical
    obtain ⟨x, hx⟩ := exists_ne (0 : E)
    have : Infinite E := Infinite.of_injective _ (smul_left_injective ℝ hx)
    exact aleph0_le_mk_iff.mpr (Infinite.of_injective _
      (lp.isometry_single (E := fun _ : I ↦ E) (p := ∞) (Classical.arbitrary I)).injective)
  refine (density_le_card _).trans ?_
  rw [card, max_eq_right hi]
  refine hle.trans ?_
  rw [mk_arrow]
  refine (power_le_power_right (lift_le.{u}.mpr hm)).trans_eq ?_
  rw [lift_power, lift_aleph0, ← Cardinal.power_mul, aleph0_mul_eq h]

/-- Over separable coefficients the density is the cardinality of
the power set of the index. -/
theorem density_lInfty_of_separable [SeparableSpace E] :
    density ℓ^∞(I, E) = 2 ^ lift.{v} #I := by
  refine le_antisymm ?_ (two_power_le_density_lInfty I)
  rw [density_lInfty, density_eq_aleph0_iff.mpr (inferInstance : SeparableSpace E), lift_aleph0]
  have h : ℵ₀ ≤ lift.{v} #I := aleph0_le_lift.mpr (aleph0_le_mk I)
  exact (power_le_power_right aleph0_le_continuum).trans_eq
    (by rw [← two_power_aleph0, ← Cardinal.power_mul, aleph0_mul_eq h])

end TopologyByExample.Banach
