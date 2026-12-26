/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HomogeneousBiLipschitz
public import TopologyByExample.Theorems.BanachCK.Restriction
import TopologyByExample.Theorems.Banach.Sequence.C0Map

/-!
# Lipschitz equivalence of the ranges of continuous functions

A Lipschitz map fixing zero acts by pointwise composition on functions
vanishing at infinity, with no change of Lipschitz bound. Consequently
homogeneous bi-Lipschitz equivalence passes to arbitrary c₀ sums and
spaces of continuous functions on compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped NNReal ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {X E F : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedAddCommGroup F]
  {f : E → F} (hf : Continuous f) (hz : f 0 = 0)

/-- Pointwise composition with a continuous map fixing the origin. -/
def mapZeroAtInfty (g : C₀(X, E)) : C₀(X, F) where
  toFun x := f (g x)
  continuous_toFun := hf.comp (map_continuous g)
  zero_at_infty' := (hf.tendsto' 0 0 hz).comp (zero_at_infty g)

/-- Pointwise formula for composition. -/
@[simp] theorem mapZeroAtInfty_apply (g : C₀(X, E)) (x : X) :
    mapZeroAtInfty hf hz g x = f (g x) := rfl

/-- Composition preserves a Lipschitz bound. -/
theorem lipschitz_mapZeroAtInfty {c : ℝ≥0} (hl : LipschitzWith c f) :
    LipschitzWith c (mapZeroAtInfty (X := X) hl.continuous hz) := by
  refine LipschitzWith.of_dist_le_mul fun g h ↦ ?_
  rw [dist_eq_norm]
  refine (C0.norm_le (by positivity)).mpr fun x ↦ ?_
  change ‖f (g x) - f (h x)‖ ≤ _
  rw [← dist_eq_norm]
  exact (hl.dist_le_mul _ _).trans (mul_le_mul_of_nonneg_left (dist_c0_apply_le g h x)
    c.coe_nonneg)

variable [NormedSpace ℝ E] [NormedSpace ℝ F]

/-- Composition with a homogeneous map is homogeneous. -/
theorem mapZeroAtInfty_smul (hm : ∀ (r : ℝ) y, f (r • y) = r • f y) (r : ℝ) (g : C₀(X, E)) :
    mapZeroAtInfty hf hz (r • g) = r • mapZeroAtInfty hf hz g :=
  ZeroAtInftyContinuousMap.ext fun x ↦ hm r (g x)

namespace HomogeneousBiLipschitzEquivalent

variable (X)

/-- A homogeneous bi-Lipschitz equivalence passes to continuous functions
vanishing at infinity, in particular to c₀ sums on discrete spaces. -/
theorem zeroAtInfty (h : HomogeneousBiLipschitzEquivalent E F) :
    HomogeneousBiLipschitzEquivalent C₀(X, E) C₀(X, F) := by
  obtain ⟨e, hm, c, d, hl, hi⟩ := h
  have hz := map_zero_of_homogeneous e hm
  have hz' := e.symm_apply_eq.mpr hz.symm
  have ha := lipschitz_mapZeroAtInfty (X := X) hz hl
  have hb := lipschitz_mapZeroAtInfty (X := X) hz' hi
  let a : C₀(X, E) ≃ₜ C₀(X, F) :=
    { toFun := mapZeroAtInfty e.continuous hz
      invFun := mapZeroAtInfty e.symm.continuous hz'
      left_inv := fun g ↦ ZeroAtInftyContinuousMap.ext fun x ↦ e.symm_apply_apply (g x)
      right_inv := fun g ↦ ZeroAtInftyContinuousMap.ext fun x ↦ e.apply_symm_apply (g x)
      continuous_toFun := ha.continuous
      continuous_invFun := hb.continuous }
  exact ⟨a, mapZeroAtInfty_smul e.continuous hz hm, c, d, ha, hb⟩

/-- The same result for all continuous functions on a compact space. -/
theorem continuousMap [CompactSpace X] (h : HomogeneousBiLipschitzEquivalent E F) :
    HomogeneousBiLipschitzEquivalent C(X, E) C(X, F) :=
  ((of_equiv (vectorCompactEquivZeroAtInfty E).toContinuousLinearEquiv).trans
    (h.zeroAtInfty X)).trans
      (of_equiv (vectorCompactEquivZeroAtInfty F).toContinuousLinearEquiv.symm)

end HomogeneousBiLipschitzEquivalent

end TopologyByExample.Banach
