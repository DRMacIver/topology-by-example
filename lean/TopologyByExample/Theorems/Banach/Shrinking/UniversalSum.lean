/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.CountableDensity
public import Mathlib.Topology.Algebra.Module.Equiv.Prod
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
import TopologyByExample.Cardinals.Operators

/-!
# A common absorbing c₀ sum of two normed spaces

The countable c₀ sum of X × Y absorbs a copy of either factor by
a bounded linear isomorphism. It has weight equal to the maximum of
the densities of the two factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open Cardinals BanachCK

universe u

section

variable (X Y : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-- The countable c₀ sum of a product absorbs the first factor. -/
def c0_prod_absorb : (X × C₀(ℕ, X × Y)) ≃L[ℝ] C₀(ℕ, X × Y) :=
  let e := C0.prodEquiv (𝕜 := ℝ) (ι := ℕ) (E := X) (F := Y)
  (((ContinuousLinearEquiv.refl ℝ X).prodCongr e).trans
    (ContinuousLinearEquiv.prodAssoc ℝ X C₀(ℕ, X) C₀(ℕ, Y)).symm).trans
      ((C0.shiftEquiv.prodCongr (ContinuousLinearEquiv.refl ℝ _)).trans e.symm)

/-- Exchange the factors at every coordinate. -/
def c0_prod_swap : C₀(ℕ, X × Y) ≃L[ℝ] C₀(ℕ, Y × X) :=
  C0.mapEquiv (ContinuousLinearEquiv.prodComm ℝ X Y)

/-- The countable c₀ sum of a product absorbs the second factor. -/
def c0_prod_absorb_right : (Y × C₀(ℕ, X × Y)) ≃L[ℝ] C₀(ℕ, X × Y) :=
  (((ContinuousLinearEquiv.refl ℝ Y).prodCongr (c0_prod_swap X Y)).trans
    (c0_prod_absorb Y X)).trans (c0_prod_swap X Y).symm

end

section

variable {X F : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Absorption by a linear isomorphism gives a complemented embedding. -/
theorem exists_retraction_of_absorb (e : (X × F) ≃L[ℝ] F) :
    ∃ i : X →L[ℝ] F, ∃ j : F →L[ℝ] X, LeftInverse j i := by
  refine ⟨e.toContinuousLinearMap.comp (ContinuousLinearMap.inl ℝ X F),
    (ContinuousLinearMap.fst ℝ X F).comp e.symm.toContinuousLinearMap, fun x ↦ ?_⟩
  change (e.symm (e (x, 0))).1 = x
  rw [e.symm_apply_apply]

end

variable {X Y : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-- The weight of the common absorbing space is the maximum of the two densities. -/
theorem weight_c0_prod (X Y : Type u) [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] :
    weight C₀(ℕ, X × Y) = max (density X) (density Y) := by
  rw [weight_eq_density, density_c0_nat, ← weight_eq_density (X × Y), weight_prod,
    weight_eq_density, weight_eq_density]

/-- A weight bound for the product with the first factor. -/
theorem weight_prod_c0_le (h : density Y ≤ density X) :
    weight (X × C₀(ℕ, X × Y)) ≤ density X := by
  rw [weight_homeomorph (c0_prod_absorb X Y).toHomeomorph, weight_c0_prod, max_eq_left h]

/-- The corresponding weight bound for the second factor. -/
theorem weight_prod_c0_right_le (h : density X ≤ density Y) :
    weight (Y × C₀(ℕ, X × Y)) ≤ density Y := by
  rw [weight_homeomorph (c0_prod_absorb_right X Y).toHomeomorph, weight_c0_prod, max_eq_right h]

end TopologyByExample.Banach
