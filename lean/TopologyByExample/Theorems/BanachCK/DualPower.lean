/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.DualReindex
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.Disconnectedness
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Duals of finite powers of continuous function spaces

For an infinite scattered compact Hausdorff space K, the duals of the
nonempty finite powers of C(K,E) are all linearly isometric. A finite
power is the function space on a discrete finite set times K. The
product is scattered and its underlying point set is equipotent to K.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.BanachCK

open Banach

universe u v

variable (I : Type v) [Fintype I] (K : Type u) (E : Type*) [NormedAddCommGroup E]
  [NormedSpace ℝ E]

section

variable [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace K] [CompactSpace K]

/-- A finite disjoint union gives a finite power with its supremum norm. -/
def finitePowerIsometry : C(I × K, E) ≃ₗᵢ[ℝ] (I → C(K, E)) where
  toFun f i := f.comp ⟨Prod.mk i, continuous_const.prodMk continuous_id⟩
  invFun g := ⟨fun x ↦ g x.1 x.2, continuous_prod_of_discrete_left.mpr fun i ↦ (g i).continuous⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' f := by
    refine le_antisymm ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr fun i ↦
      (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ f.norm_coe_le_norm (i, x)) ?_
    refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr ?_
    rintro ⟨i, x⟩
    let g (i : I) := f.comp (⟨Prod.mk i, continuous_const.prodMk continuous_id⟩ : C(K, I × K))
    exact ((g i).norm_coe_le_norm x).trans (norm_le_pi_norm g i)

/-- Currying preserves pointwise values. -/
@[simp]
theorem finitePowerIsometry_apply (f : C(I × K, E)) (i : I) (x : K) :
    finitePowerIsometry I K E f i x = f (i, x) := rfl

end

variable [Nonempty I] [Infinite K]

omit [Fintype I] in
/-- Taking a nonzero finite number of copies does not change the size of an infinite set. -/
theorem nonempty_equiv_finite_copies [Finite I] : Nonempty (I × K ≃ K) := by
  have hk : ℵ₀ ≤ lift.{v} #K := by simp
  have hi : lift.{u} #I ≤ ℵ₀ := by simp
  have he : #(I × K) = lift.{v} #K := by
    rw [mk_prod, Cardinal.mul_eq_right hk (hi.trans hk) (by simp)]
  exact lift_mk_eq'.mp (by rw [he]; simp)

variable [TopologicalSpace K] [CompactSpace K] [T2Space K] [ScatteredSpace K]

/-- The duals of all positive finite powers of C(K,E) have the same linear isometry type. -/
def dualPowerEquiv : ((I → C(K, E)) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C(K, E) →L[ℝ] ℝ) := by
  let : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  exact (precompIsometry (finitePowerIsometry I K E)).trans
    (vectorDualReindex (nonempty_equiv_finite_copies I K).some E)

end TopologyByExample.BanachCK
