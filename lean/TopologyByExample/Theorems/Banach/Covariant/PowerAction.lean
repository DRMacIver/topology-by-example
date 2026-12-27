/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.BoundedAction
public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# Coordinatewise powers of uniformly bounded actions

If a group acts on a normed space with a common operator bound,
its powers act on ℓᵖ sums of that space with the very same bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open scoped ENNReal

namespace TopologyByExample.Banach.UniformlyBoundedAction

/-- Constant-fibre ℓᵖ sum. -/
abbrev Vectors (ι K : Type*) [NormedAddCommGroup K] (p : ℝ≥0∞) : Type _ :=
  lp (fun _ : ι ↦ K) p

variable {G K ι : Type*} [Group G] [NormedAddCommGroup K] [NormedSpace ℝ K]
  (π : UniformlyBoundedAction G K) {p : ℝ≥0∞}

theorem norm_act_le_smul (g : G) (x : K) : ‖π.act g x‖ ≤ ‖π.bound • x‖ := by
  rw [norm_smul, Real.norm_of_nonneg π.bound_pos.le]
  exact π.norm_act_le g x

/-- Apply the group elements coordinate by coordinate. -/
def coordinatewise (g : ι → G) (x : Vectors ι K p) : Vectors ι K p :=
  ⟨fun i ↦ π.act (g i) (x i),
    (lp.memℓp (π.bound • x)).mono' fun i ↦ π.norm_act_le_smul (g i) (x i)⟩

theorem coordinatewise_apply (g : ι → G) (x : Vectors ι K p) (i : ι) :
    π.coordinatewise g x i = π.act (g i) (x i) := rfl

theorem coordinatewise_one (x : Vectors ι K p) : π.coordinatewise 1 x = x := by
  ext i
  rw [coordinatewise_apply, Pi.one_apply, map_one, one_apply_eq_self]

theorem coordinatewise_mul (g h : ι → G) (x : Vectors ι K p) :
    π.coordinatewise (g * h) x = π.coordinatewise g (π.coordinatewise h x) := by
  ext i
  rw [coordinatewise_apply, Pi.mul_apply, map_mul, mul_apply_eq_comp,
    coordinatewise_apply, coordinatewise_apply]

/-- The coordinatewise action of a group power on an ℓᵖ sum. -/
def power (ι : Type*) (p : ℝ≥0∞) [Fact (1 ≤ p)] :
    UniformlyBoundedAction (ι → G) (Vectors ι K p) where
  act :=
    { toFun := fun g ↦
        { toFun := π.coordinatewise g
          invFun := π.coordinatewise g⁻¹
          left_inv := fun x ↦ by rw [← coordinatewise_mul, inv_mul_cancel, coordinatewise_one]
          right_inv := fun x ↦ by rw [← coordinatewise_mul, mul_inv_cancel, coordinatewise_one]
          map_add' := fun x y ↦ by
            ext i
            exact map_add (π.act (g i)) (x i) (y i)
          map_smul' := fun a x ↦ by
            ext i
            exact map_smul (π.act (g i)) a (x i) }
      map_one' := LinearEquiv.ext π.coordinatewise_one
      map_mul' := fun g h ↦ LinearEquiv.ext (π.coordinatewise_mul g h) }
  bound := π.bound
  bound_pos := π.bound_pos
  norm_act_le g x := by
    have hp : p ≠ 0 := (zero_lt_one.trans_le (Fact.out : 1 ≤ p)).ne'
    have h := lp.norm_mono (x := π.coordinatewise g x) (y := π.bound • x) hp
      fun i ↦ π.norm_act_le_smul (g i) (x i)
    rw [norm_smul, Real.norm_of_nonneg π.bound_pos.le] at h
    exact h

variable [Fact (1 ≤ p)]

theorem power_apply (g : ι → G) (x : Vectors ι K p) (i : ι) :
    (π.power ι p).act g x i = π.act (g i) (x i) := rfl

theorem power_single [DecidableEq ι] (g : ι → G) (i : ι) (x : K) :
    (π.power ι p).act g (lp.single p i x) = lp.single p i (π.act (g i) x) := by
  ext j
  by_cases h : j = i
  · subst j
    simp [power_apply]
  · simp [power_apply, Pi.single_eq_of_ne h]

end TopologyByExample.Banach.UniformlyBoundedAction
