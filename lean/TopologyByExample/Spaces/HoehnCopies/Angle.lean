/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Slowing angular motion near the rays

In each turn almost all angular change takes place near the midpoint
of each step. The correction is continuous and periodic, so an entire
sequence of turns can use the same angular coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

/-- Clip a real number to the unit interval. -/
def clip (u : ℝ) := max 0 (min 1 u)

theorem clip_cont : Continuous clip := by unfold clip; fun_prop

theorem clip_mono : Monotone clip :=
  fun _ _ h ↦ max_le_max le_rfl (min_le_min le_rfl h)

theorem clip_nonneg (x : ℝ) : 0 ≤ clip x := le_max_left _ _

theorem clip_le (x : ℝ) : clip x ≤ 1 := max_le zero_le_one (min_le_left _ _)

theorem clip_below {x : ℝ} (hx : x ≤ 0) : clip x = 0 :=
  max_eq_left ((min_le_right _ _).trans hx)

theorem clip_above {x : ℝ} (hx : 1 ≤ x) : clip x = 1 := by
  rw [clip, min_eq_left hx, max_eq_right zero_le_one]

theorem clip_eq {x : ℝ} (hx : x ∈ Icc 0 1) : clip x = x := by
  rw [clip, min_eq_right hx.2, max_eq_right hx.1]

theorem clip_dist (x y : ℝ) : |clip x - clip y| ≤ |x - y| := by
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le (by simp) ?_)
  exact (abs_min_sub_min_le_max _ _ _ _).trans (max_le (by simp) le_rfl)

/-- The angular clock on a single unit interval. -/
def speed (δ u : ℝ) :=
  δ * u + (1 - δ) * clip (1 / 2 + (u - 1 / 2) / δ)

/-- The full, unwrapped angular coordinate. -/
def angle (δ q : ℝ) := (⌊q⌋ : ℝ) + speed δ (Int.fract q)

variable {δ q : ℝ}

theorem speed_cont (δ : ℝ) : Continuous (speed δ) := by
  unfold speed
  exact (continuous_const.mul continuous_id).add (continuous_const.mul (clip_cont.comp
    (continuous_const.add ((continuous_id.sub continuous_const).div_const _))))

theorem speed_strict (hδ : 0 < δ) (hl : δ ≤ 1) : StrictMono (speed δ) := by
  intro t u h
  exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left h hδ)
    (mul_le_mul_of_nonneg_left (clip_mono
      (add_le_add le_rfl (div_le_div_of_nonneg_right (sub_le_sub h.le le_rfl) hδ.le)))
        (sub_nonneg.mpr hl))

theorem speed_low (hδ : 0 < δ) (hq : q ≤ (1 - δ) / 2) : speed δ q = δ * q := by
  have h : 1 / 2 + (q - 1 / 2) / δ ≤ 0 := by
    have : (q - 1 / 2) / δ ≤ -(1 / 2) := (div_le_iff₀ hδ).mpr (by linarith)
    linarith
  rw [speed, clip_below h, mul_zero, add_zero]

theorem speed_high (hδ : 0 < δ) (hq : (1 + δ) / 2 ≤ q) : speed δ q = δ * q + (1 - δ) := by
  have h : 1 ≤ 1 / 2 + (q - 1 / 2) / δ := by
    have : 1 / 2 ≤ (q - 1 / 2) / δ := (le_div_iff₀ hδ).mpr (by linarith)
    linarith
  rw [speed, clip_above h, mul_one]

theorem speed_start (hδ : 0 < δ) (hl : δ ≤ 1) : speed δ 0 = 0 := by
  rw [speed_low hδ (by linarith), mul_zero]

theorem speed_end (hδ : 0 < δ) (hl : δ ≤ 1) : speed δ 1 = 1 := by
  rw [speed_high hδ (by linarith)]
  ring

theorem angle_cont (hδ : 0 < δ) (hl : δ ≤ 1) : Continuous (angle δ) := by
  let f := fun t : ℝ ↦ speed δ t - t
  have hf : Continuous f := (speed_cont δ).sub continuous_id
  have he : f 0 = f 1 := by simp [f, speed_start hδ hl, speed_end hδ hl]
  have ha : angle δ = fun q ↦ q + (f ∘ Int.fract) q := by
    funext q
    simp only [angle, comp_apply, f]
    linarith [Int.floor_add_fract q]
  rw [ha]
  exact continuous_id.add (hf.continuousOn.comp_fract'' he)

theorem angle_strict (hδ : 0 < δ) (hl : δ ≤ 1) : StrictMono (angle δ) := by
  intro t u h
  have hs := speed_strict hδ hl
  unfold angle
  rcases (Int.floor_mono h.le).eq_or_lt with he | he
  · rw [he]
    exact add_lt_add_right (hs (by unfold Int.fract; rw [he]; linarith)) _
  have hh : (⌊t⌋ : ℝ) + 1 ≤ (⌊u⌋ : ℝ) := by exact_mod_cast (show ⌊t⌋ + 1 ≤ ⌊u⌋ by omega)
  have hu := hs.monotone (Int.fract_nonneg u)
  have ht := hs (Int.fract_lt_one t)
  rw [speed_start hδ hl] at hu
  rw [speed_end hδ hl] at ht
  linarith

theorem angle_period (δ q : ℝ) (k : ℤ) : angle δ (q + k) = angle δ q + k := by
  rw [angle, Int.floor_add_intCast, Int.fract_add_intCast, angle, Int.cast_add]
  ring

theorem angle_zero (hδ : 0 < δ) (hl : δ ≤ 1) : angle δ 0 = 0 := by
  simp [angle, speed_start hδ hl]

theorem angle_nat (hδ : 0 < δ) (hl : δ ≤ 1) (k : ℕ) : angle δ k = (k : ℝ) := by
  simpa [angle_zero hδ hl] using angle_period δ 0 k

theorem angle_half (δ : ℝ) (k : ℕ) : angle δ ((k : ℝ) + 1 / 2) = (k : ℝ) + 1 / 2 := by
  have hh : angle δ (1 / 2) = 1 / 2 := by
    rw [angle, Int.fract_eq_self.mpr ⟨by norm_num, by norm_num⟩,
      Int.floor_eq_zero_iff.mpr ⟨by norm_num, by norm_num⟩, Int.cast_zero]
    norm_num [speed, clip]
    ring
  simpa only [hh, add_comm, Int.cast_natCast] using angle_period δ (1 / 2) k

private theorem angle_interval (h : q ∈ Ico 0 1) : angle δ q = speed δ q := by
  rw [angle, Int.fract_eq_self.mpr h, Int.floor_eq_zero_iff.mpr h, Int.cast_zero, zero_add]

theorem angle_near (hδ : 0 < δ) (hl : δ ≤ 1) (k : ℕ)
    (h : |q - k| ≤ (1 - δ) / 2) : |angle δ q - k| ≤ δ := by
  have hs := (angle_strict hδ hl).monotone
  have hu : angle δ ((1 - δ) / 2) ≤ δ := by
    rw [angle_interval ⟨by linarith, by linarith⟩, speed_low hδ le_rfl]
    exact mul_le_of_le_one_right hδ.le (by linarith)
  have hd : 1 - δ ≤ angle δ ((1 + δ) / 2) := by
    rcases hl.eq_or_lt with h | h
    · have := hs (by linarith : (0 : ℝ) ≤ (1 + δ) / 2)
      linarith [angle_zero hδ hl]
    rw [angle_interval ⟨by linarith, by linarith⟩, speed_high hδ le_rfl]
    exact le_add_of_nonneg_left (by positivity)
  have hl' : -δ ≤ angle δ (-((1 - δ) / 2)) := by
    have he := angle_period δ ((1 + δ) / 2) (-1)
    push_cast at he
    rw [show (1 + δ) / 2 + -1 = -((1 - δ) / 2) by ring] at he
    linarith
  have he : angle δ q - k = angle δ (q - k) := by
    simpa only [Int.cast_neg, Int.cast_natCast, sub_eq_add_neg] using
      (angle_period δ q (-(k : ℤ))).symm
  rw [he]
  exact abs_le.mpr ⟨hl'.trans (hs (abs_le.mp h).1), (hs (abs_le.mp h).2).trans hu⟩

end TopologyByExample.HoehnCopies
