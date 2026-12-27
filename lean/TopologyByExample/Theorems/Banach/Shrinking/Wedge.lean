/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith

/-!
# A radial collapse and its perturbations

The initial height is `s`. At that height the output radius `t` may
range from zero up to `reach d δ s`. Conversely, given the output radius
the possible initial heights run from `floorAt d δ t` to one. Rescale
this interval to the full unit interval. When the perturbation `δ` is
positive, no radial coordinate is lost.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking.Wedge

/-- Available radius at a given height. -/
def reach (d δ s : ℝ) : ℝ := min 1 (max (2 * s + d) ((δ + 2 * s + d) / 2))

/-- Least possible input height for a given output radius. -/
def floorAt (d δ t : ℝ) : ℝ := max 0 (min ((t - d) / 2) ((2 * t - d - δ) / 2))

variable {d δ t s : ℝ}

theorem reach_le_one : reach d δ s ≤ 1 := min_le_left _ _

theorem reach_nonneg (hd : 0 ≤ d) (hs : 0 ≤ s) : 0 ≤ reach d δ s :=
  le_min zero_le_one (le_max_of_le_left (by linarith))

theorem reach_pos (hd : 0 ≤ d) (hδ : 0 < δ) (hs : 0 ≤ s) : 0 < reach d δ s :=
  lt_min zero_lt_one (lt_max_of_lt_right (by linarith))

theorem reach_zero (hd : 0 ≤ d) (hs : 0 ≤ s) : reach d 0 s = min 1 (2 * s + d) := by
  unfold reach
  rw [max_eq_left (by linarith)]

theorem floorAt_nonneg : 0 ≤ floorAt d δ t := le_max_left _ _

theorem floorAt_le (hd : 0 ≤ d) (ht : 0 ≤ t) : floorAt d δ t ≤ t / 2 :=
  max_le (by linarith) ((min_le_left _ _).trans (by linarith))

theorem floorAt_lt_one (hd : 0 ≤ d) (ht : t ∈ I) : floorAt d δ t < 1 :=
  (floorAt_le hd ht.1).trans_lt (by linarith [ht.2])

theorem floorAt_le_iff (ht : t ≤ 1) (hs : 0 ≤ s) :
    floorAt d δ t ≤ s ↔ t ≤ reach d δ s := by
  rw [floorAt, reach, max_le_iff, le_min_iff, and_iff_right hs, and_iff_right ht,
    min_le_iff, le_max_iff]
  exact or_congr (by constructor <;> intro h <;> linarith) (by constructor <;> intro h <;> linarith)

/-- The two radial choices agree outside the small central ball. -/
theorem reach_eq_of_lt {u : ℝ} (hd : 0 ≤ d) (hs : 0 ≤ s) (hu : u ≤ 1)
    (h : δ < reach d δ s * u) : reach d δ s = reach d 0 s := by
  have hlt := h.trans_le (mul_le_of_le_one_right (reach_nonneg hd hs) hu)
  rw [reach_zero hd hs, reach]
  have hmax := hlt.trans_le (min_le_right 1 (max (2 * s + d) ((δ + 2 * s + d) / 2)))
  rw [lt_max_iff] at hmax
  rw [max_eq_left (by rcases hmax with h | h <;> linarith)]

theorem floorAt_eq_of_le (ht : 0 ≤ t) (h : δ ≤ t) :
    floorAt d δ t = floorAt d 0 t := by
  unfold floorAt
  rw [min_eq_left (by linarith), min_eq_left (by linarith)]

/-- Convert the initial to the final height. -/
def lower (a s : ℝ) : ℝ := (s - a) / (1 - a)

/-- Recover the initial height from the final one. -/
def raise (a s : ℝ) : ℝ := a + (1 - a) * s

variable {a : ℝ}

theorem lower_mem (ha : a < 1) (hs : s ≤ 1) (hl : a ≤ s) : lower a s ∈ I :=
  ⟨div_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr ha.le),
    (div_le_one (sub_pos.mpr ha)).mpr (by linarith)⟩

theorem le_raise (ha : a < 1) (hs : 0 ≤ s) : a ≤ raise a s :=
  le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr ha.le) hs)

theorem raise_mem (h₀ : 0 ≤ a) (ha : a < 1) (hs : s ∈ I) : raise a s ∈ I :=
  ⟨h₀.trans (le_raise ha hs.1), by
    unfold raise
    linarith [mul_le_of_le_one_right (sub_nonneg.mpr ha.le) hs.2]⟩

@[simp] theorem raise_lower (ha : a < 1) (s : ℝ) : raise a (lower a s) = s := by
  rw [raise, lower, mul_div_cancel₀ _ (sub_pos.mpr ha).ne', add_sub_cancel]

@[simp] theorem lower_raise (ha : a < 1) (s : ℝ) : lower a (raise a s) = s := by
  rw [lower, raise, add_sub_cancel_left, mul_div_cancel_left₀ _ (sub_pos.mpr ha).ne']

end TopologyByExample.Banach.Shrinking.Wedge
