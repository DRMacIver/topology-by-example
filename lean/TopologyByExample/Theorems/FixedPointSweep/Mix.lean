/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Tiling
public import Mathlib.Analysis.Convex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Affine interpolation in a rectangle

A strictly positive proportion of an interior point is enough to
place a segment point in the relative interior. For arbitrary real
parameters we use the same formula for continuation along a ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {x y z w : V m} {s t : ℝ}

/-- Interpolate from the second argument to the first. -/
def mix (t : ℝ) (x y : V m) := t • x + (1 - t) • y

theorem mix_apply (i : Fin m) : mix t x y i = t * x i + (1 - t) * y i := rfl

@[simp] theorem mix_one (x y : V m) : mix 1 x y = x := by simp [mix]
@[simp] theorem mix_zero (x y : V m) : mix 0 x y = y := by simp [mix]
@[simp] theorem mix_self (t : ℝ) (x : V m) : mix t x x = x := by unfold mix; module

theorem mix_flip (t : ℝ) (x y : V m) : mix (1 - t) x y = mix t y x := by unfold mix; module

theorem mix_mul (s t : ℝ) (x y : V m) : mix s (mix t x y) y = mix (s * t) x y := by
  unfold mix
  module

theorem mix_left (ht : t ≠ 0) (h : mix t x y = mix t z y) : x = z :=
  smul_right_injective _ ht (add_right_cancel h)

theorem mix_right (ht : t ≠ 1) (h : mix t x y = mix t x z) : y = z :=
  smul_right_injective _ (sub_ne_zero.mpr (Ne.symm ht)) (add_left_cancel h)

@[fun_prop]
theorem continuous_mix {X : Type*} [TopologicalSpace X] {f : X → ℝ} {g h : X → V m}
    (hf : Continuous f) (hg : Continuous g) (hh : Continuous h) :
    Continuous fun x ↦ mix (f x) (g x) (h x) :=
  (hf.smul hg).add ((continuous_const.sub hf).smul hh)

namespace Panel

variable {A : Panel m}

theorem mix_mem (ht : t ∈ Icc (0 : ℝ) 1) (hx : x ∈ A.region) (hy : y ∈ A.region) :
    mix t x y ∈ A.region :=
  convex_Icc (𝕜 := ℝ) _ _ hx hy ht.1 (sub_nonneg.mpr ht.2) (add_sub_cancel _ _)

theorem mix_core (ht : t ∈ Ico (0 : ℝ) 1) (hx : x ∈ A.region) (hy : y ∈ A.core) :
    mix t x y ∈ A.core := by
  refine ⟨mix_mem ⟨ht.1, ht.2.le⟩ hx hy.1, ?_⟩
  intro i hi
  have hl := mul_nonneg ht.1 (sub_nonneg.mpr (hx.1 i))
  have hu := mul_nonneg ht.1 (sub_nonneg.mpr (hx.2 i))
  obtain ⟨ha, hb⟩ := hy.2 i hi
  rw [mix_apply]
  constructor
  · linarith [mul_pos (sub_pos.mpr ht.2) (sub_pos.mpr ha)]
  · linarith [mul_pos (sub_pos.mpr ht.2) (sub_pos.mpr hb)]

end Panel

end TopologyByExample.FixedPointIndex.Sweep
