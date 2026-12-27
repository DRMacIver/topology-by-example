/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Fan
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Extending a change of radial parameter on one ray

Use a weight depending only on slope to interpolate between a strictly
increasing radial change and the identity. The resulting map preserves
all slopes. It fixes the other four rays pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- Weight for the change of parameter on ray `d`. -/
def weight (d : Arm) (s : ℝ) := max 0 (1 - |s - slope d|)

/-- The weighted change of radial parameter. -/
def blend (d : Arm) (g : ℝ → ℝ) (s t : ℝ) := t + weight d s * (g t - t)

/-- Extend the change along ray `d` to the whole plane. -/
def radialMap (d : Arm) (g : ℝ → ℝ) (z : Plane) : Plane :=
  let s := z.1 / z.2
  (z.1 + s * (weight d s * (g z.2 - z.2)), blend d g s z.2)

variable {d e : Arm} {g : ℝ → ℝ} {s : ℝ} {z : Plane}

theorem weight_nonneg (d : Arm) (s : ℝ) : 0 ≤ weight d s := le_max_left _ _

theorem weight_le (d : Arm) (s : ℝ) : weight d s ≤ 1 :=
  max_le zero_le_one (sub_le_self _ (abs_nonneg _))

theorem weight_slope (d : Arm) : weight d (slope d) = 1 := by simp [weight]

theorem weight_away (h : d ≠ e) : weight d (slope e) = 0 := by
  apply max_eq_left
  have hh : d.val ≠ e.val := fun he ↦ h (Fin.ext he)
  unfold slope
  rw [sub_sub_sub_cancel_right]
  rcases lt_or_gt_of_ne hh with he | he
  · have h' : (d.val : ℝ) + 1 ≤ e.val := by exact_mod_cast he
    linarith [le_abs_self ((e.val : ℝ) - d.val)]
  have h' : (e.val : ℝ) + 1 ≤ d.val := by exact_mod_cast he
  linarith [neg_le_abs ((e.val : ℝ) - d.val)]

theorem blend_strict (d : Arm) (hg : StrictMono g) (s : ℝ) : StrictMono (blend d g s) := by
  intro t u h
  rcases (weight_nonneg d s).eq_or_lt with he | he
  · simpa only [blend, ← he, zero_mul, add_zero] using h
  have h₁ := mul_lt_mul_of_pos_left (hg h) he
  have h₂ := mul_le_mul_of_nonneg_left h.le (sub_nonneg.mpr (weight_le d s))
  unfold blend
  linarith

theorem radialMap_zero (d : Arm) (hg : g 0 = 0) (hz : z.2 = 0) : radialMap d g z = z := by
  apply Prod.ext <;> simp [radialMap, blend, hz, hg]

theorem radialMap_ne (d : Arm) (hg : StrictMono g) (h₀ : g 0 = 0) (hz : z.2 ≠ 0) :
    (radialMap d g z).2 ≠ 0 := by
  intro he
  apply hz
  apply (blend_strict d hg (z.1 / z.2)).injective
  exact he.trans (by simp [blend, h₀])

theorem radialMap_ratio (d : Arm) (hg : StrictMono g) (h₀ : g 0 = 0) (z : Plane) :
    (radialMap d g z).1 / (radialMap d g z).2 = z.1 / z.2 := by
  by_cases hz : z.2 = 0
  · rw [radialMap_zero d h₀ hz]
  apply (div_eq_iff (radialMap_ne d hg h₀ hz)).mpr
  simp only [radialMap, blend, mul_add, div_mul_cancel₀ _ hz]

theorem radialMap_inj (d : Arm) (hg : StrictMono g) (h₀ : g 0 = 0) :
    Injective (radialMap d g) := by
  intro z w he
  have hh := (radialMap_ratio d hg h₀ z).symm.trans
    ((congrArg (fun v : Plane ↦ v.1 / v.2) he).trans (radialMap_ratio d hg h₀ w))
  have hv := congrArg Prod.snd he
  change blend d g (z.1 / z.2) z.2 = blend d g (w.1 / w.2) w.2 at hv
  rw [hh] at hv
  have hy := (blend_strict d hg _).injective hv
  by_cases hz : z.2 = 0
  · rw [radialMap_zero d h₀ hz, radialMap_zero d h₀ (hy.symm.trans hz)] at he
    exact he
  rw [← hy] at hh
  exact Prod.ext ((div_left_inj₀ hz).mp hh) hy

theorem radialMap_ray (d : Arm) (h₀ : g 0 = 0) (r : ℝ) :
    radialMap d g (ray d r) = ray d (g r) := by
  by_cases hr : r = 0
  · subst r
    rw [radialMap_zero d h₀ rfl, h₀]
  simp only [radialMap, ray, mul_div_cancel_left₀ _ hr, blend, weight_slope]
  congr 1 <;> ring

theorem radialMap_other (h : d ≠ e) (h₀ : g 0 = 0) (r : ℝ) :
    radialMap d g (ray e r) = ray e r := by
  by_cases hr : r = 0
  · subst r
    exact radialMap_zero d h₀ rfl
  simp [radialMap, ray, mul_div_cancel_left₀ _ hr, blend, weight_away h]

end TopologyByExample.HoehnCopies
