/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Moore
import Mathlib.Algebra.Ring.GeomSum

/-!
# Centered Fourier modes for seven slots

We index the Fourier coefficients by the integers from minus three
through three. Pairing opposite coefficients will allow a contraction
of the diagonal action.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

/-- The seven Fourier modes. -/
abbrev J := Fin 7

/-- Center the index around zero. -/
def exponent (i : J) : ℤ := (i.val : ℤ) - 3

/-- A scalar on the corresponding Fourier mode. -/
def weight (i : J) (z : Circle) : ℂ := ↑(z ^ exponent i)

theorem weight_mul (i : J) (z w : Circle) : weight i (z * w) = weight i z * weight i w := by
  simp [weight,mul_zpow]

theorem weight_one (i : J) : weight i 1 = 1 := by simp [weight]

theorem weight_cont (i : J) : Continuous (weight i) := by
  unfold weight
  fun_prop

theorem sum_zero {d : D} (hd : d ≠ 1) : ∑ i : J, weight i (phase d) = 0 := by
  have he : (phase d : ℂ) ≠ 1 := fun e ↦ hd (Cyc.injective
    ((show phase d = 1 from Subtype.ext e).trans (map_one phase).symm))
  have hs : ∑ i ∈ Finset.range 7, (phase d : ℂ) ^ i = 0 := by
    apply (mul_eq_zero.mp (show _ * ((phase d : ℂ) - 1) = 0 from ?_)).resolve_right
      (sub_ne_zero.mpr he)
    rw [geom_sum_mul, ← Circle.coe_pow, Cyc.power, Circle.coe_one, sub_self]
  have hw (i : J) : weight i (phase d) =
      (phase d : ℂ) ^ i.val * (((phase d) ^ (-3 : ℤ) : Circle) : ℂ) := by
    rw [weight,exponent,sub_eq_add_neg,zpow_add,zpow_natCast,Circle.coe_mul,Circle.coe_pow]
  simp only [hw, ← Finset.sum_mul, Fin.sum_univ_eq_sum_range, hs, zero_mul]

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]

/-- Translate the input slots. -/
def shift (d : D) (v : D → V) : D → V := fun e ↦ v (e * d)

/-- Fourier coefficients without normalization. -/
def coeff (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] :
    (D → V) →ₗ[ℂ] (J → V) where
  toFun v i := ∑ d, weight i (phase d) • v d
  map_add' v w := funext fun i ↦ by simp [smul_add, Finset.sum_add_distrib]
  map_smul' c v := funext fun i ↦ by simp [Finset.smul_sum, smul_comm _ c]

theorem coeff_apply (v : D → V) (i : J) :
    coeff V v i = ∑ d, weight i (phase d) • v d := rfl

theorem coeff_injective : Injective (coeff V) := by
  apply LinearMap.ker_eq_bot.mp
  refine LinearMap.ker_eq_bot'.mpr fun v hv ↦ ?_
  funext d
  have hs : ∑ i : J, weight i (phase d⁻¹) • coeff V v i = 0 := by simp [hv]
  simp only [coeff_apply, Finset.smul_sum, smul_smul, ← weight_mul, ← map_mul] at hs
  rw [Finset.sum_comm, Fintype.sum_eq_single d] at hs
  · simp only [inv_mul_cancel, map_one, weight_one, one_smul, Finset.sum_const,
      Finset.card_univ, J, Fintype.card_fin, ← Nat.cast_smul_eq_nsmul ℂ] at hs
    exact (smul_eq_zero.mp hs).resolve_left (by norm_num)
  · intro e he
    rw [← Finset.sum_smul, sum_zero (mt inv_mul_eq_one.mp he.symm),zero_smul]

/-- Fourier isomorphism for any finite-dimensional coefficients. -/
def fourier (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V] :
    (D → V) ≃L[ℂ] (J → V) := by
  have hd : Module.finrank ℂ (D → V) = Module.finrank ℂ (J → V) := by
    simp [Module.finrank_pi_fintype, D, Cyc, ZMod.card, J]
  exact (LinearEquiv.ofBijective (coeff V) ⟨coeff_injective,
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mp coeff_injective⟩
    ).toContinuousLinearEquiv

variable [FiniteDimensional ℂ V]

theorem fourier_apply (v : D → V) (i : J) :
    fourier V v i = ∑ d, weight i (phase d) • v d := rfl

theorem fourier_shift (d : D) (v : D → V) (i : J) :
    weight i (phase d) • fourier V (shift d v) i = fourier V v i := by
  rw [fourier_apply, fourier_apply, Finset.smul_sum]
  refine Fintype.sum_equiv (Equiv.mulRight d) _ _ fun e ↦ ?_
  rw [smul_smul, ← weight_mul, ← map_mul, mul_comm d]
  rfl

theorem fourier_map (A : V →L[ℂ] V) (v : D → V) (i : J) :
    fourier V (A ∘ v) i = A (fourier V v i) := by
  simp [fourier_apply, map_sum]

end Moore

end TopologyByExample.MaltsevCompact.K
