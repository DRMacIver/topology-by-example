/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# An interval with three copies of its predecessor

A scaled coordinate runs from zero to four. At the three intermediate integer levels
the lower coordinates run through the predecessor in alternate directions. Between those
levels they stay at an endpoint. The seven successive segments are coded by an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

/-- At noninteger heights the value on every lower coordinate is prescribed. -/
def Fits (t u : ℝ) : Prop :=
  ((t < 1 ∨ 2 < t ∧ t < 3) → u = 0) ∧ ((1 < t ∧ t < 2 ∨ 3 < t) → u = 1)

theorem fits_one (u : ℝ) : Fits 1 u := by unfold Fits; grind

theorem fits_three (u : ℝ) : Fits 3 u := by unfold Fits; grind

/-- A continuous code with range the interval from zero to seven on admissible pairs. -/
def fold (t u : ℝ) : ℝ :=
  t + u + 2 * min 1 (max 0 (t - 1)) * (1 - u) + 2 * min 1 (max 0 (t - 2)) * u

@[fun_prop] theorem continuous_fold : Continuous (fun p : ℝ × ℝ ↦ fold p.1 p.2) := by
  unfold fold
  fun_prop

/-- The seven segments in parameter order. -/
def Track (t u z : ℝ) : Prop :=
  (t ≤ 1 ∧ u = 0 ∧ z = t) ∨
  (t = 1 ∧ z = 1 + u) ∨
  (1 ≤ t ∧ t ≤ 2 ∧ u = 1 ∧ z = t + 1) ∨
  (t = 2 ∧ z = 4 - u) ∨
  (2 ≤ t ∧ t ≤ 3 ∧ u = 0 ∧ z = t + 2) ∨
  (t = 3 ∧ z = 5 + u) ∨
  (3 ≤ t ∧ u = 1 ∧ z = t + 3)

variable {t u z t' u' : ℝ}

private theorem ramp_left {a : ℝ} (h : t ≤ a) : min 1 (max 0 (t - a)) = 0 := by
  rw [max_eq_left (sub_nonpos.mpr h), min_eq_right zero_le_one]

private theorem ramp_right {a : ℝ} (h : a + 1 ≤ t) : min 1 (max 0 (t - a)) = 1 :=
  min_eq_left (le_max_of_le_right (by linarith))

theorem track_of_fits (h : Fits t u) : Track t u (fold t u) := by
  unfold Track fold
  rcases lt_trichotomy t 1 with hl | rfl | hl
  · rw [h.1 (.inl hl), ramp_left hl.le]
    exact .inl ⟨hl.le, rfl, by ring⟩
  · exact .inr (.inl ⟨rfl, by norm_num⟩)
  right
  right
  rcases lt_trichotomy t 2 with hm | rfl | hm
  · rw [h.2 (.inl ⟨hl, hm⟩), ramp_left hm.le]
    exact .inl ⟨hl.le, hm.le, rfl, by ring⟩
  · exact .inr (.inl ⟨rfl, by norm_num; ring⟩)
  right
  right
  rcases lt_trichotomy t 3 with hr | rfl | hr
  · rw [h.1 (.inr ⟨hm, hr⟩), ramp_right (show 1 + 1 ≤ t from by linarith)]
    exact .inl ⟨hm.le, hr.le, rfl, by ring⟩
  · exact .inr (.inl ⟨rfl, by norm_num; ring⟩)
  · rw [h.2 (.inr hr), ramp_right (show 2 + 1 ≤ t from by linarith)]
    exact .inr (.inr ⟨hr.le, rfl, by ring⟩)

theorem Track.fits (h : Track t u z) : Fits t u := by
  unfold Track at h
  unfold Fits
  grind

theorem Track.eq_fold (h : Track t u z) : fold t u = z := by
  unfold fold
  rcases h with ⟨h, rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨_, h, rfl, rfl⟩ | ⟨rfl, rfl⟩ |
      ⟨h, _, rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h, rfl, rfl⟩
  · rw [ramp_left h]
    ring
  · norm_num
  · rw [ramp_left h]
    ring
  · norm_num
    ring
  · rw [ramp_right (show 1 + 1 ≤ t from by linarith)]
    ring
  · norm_num
    ring
  · rw [ramp_right (show 2 + 1 ≤ t from by linarith)]
    ring

theorem fold_mem (ht : t ∈ Icc 0 4) (hu : u ∈ Icc 0 1) (h : Fits t u) :
    fold t u ∈ Icc 0 7 := by
  have he := track_of_fits h
  obtain ⟨ht, ht'⟩ := ht
  obtain ⟨hu, hu'⟩ := hu
  unfold Track at he
  rw [mem_Icc]
  generalize fold t u = z at he ⊢
  grind

theorem track_injective (h : Track t u z) (h' : Track t' u' z)
    (hu : u ∈ Icc 0 1) (hu' : u' ∈ Icc 0 1) : t = t' ∧ u = u' := by
  unfold Track at h h'
  rw [mem_Icc] at hu hu'
  grind

theorem fold_injective (h : Fits t u) (h' : Fits t' u')
    (hu : u ∈ Icc 0 1) (hu' : u' ∈ Icc 0 1) (he : fold t u = fold t' u') :
    t = t' ∧ u = u' := by
  have h₀ := track_of_fits h
  rw [he] at h₀
  exact track_injective h₀ (track_of_fits h') hu hu'

theorem exists_track (hz : z ∈ Icc 0 7) :
    ∃ t ∈ Icc (0 : ℝ) 4, ∃ u ∈ Icc (0 : ℝ) 1, Track t u z := by
  obtain ⟨ha, hb⟩ := hz
  unfold Track
  by_cases h₁ : z ≤ 1
  · exact ⟨z, ⟨ha, by linarith⟩, 0, by norm_num, .inl ⟨h₁, rfl, rfl⟩⟩
  by_cases h₂ : z ≤ 2
  · exact ⟨1, by norm_num, z - 1, ⟨by linarith, by linarith⟩, .inr (.inl ⟨rfl, by ring⟩)⟩
  by_cases h₃ : z ≤ 3
  · exact ⟨z - 1, ⟨by linarith, by linarith⟩, 1, by norm_num,
      .inr (.inr (.inl ⟨by linarith, by linarith, rfl, by ring⟩))⟩
  by_cases h₄ : z ≤ 4
  · exact ⟨2, by norm_num, 4 - z, ⟨by linarith, by linarith⟩,
      .inr (.inr (.inr (.inl ⟨rfl, by ring⟩)))⟩
  by_cases h₅ : z ≤ 5
  · exact ⟨z - 2, ⟨by linarith, by linarith⟩, 0, by norm_num,
      .inr (.inr (.inr (.inr (.inl ⟨by linarith, by linarith, rfl, by ring⟩))))⟩
  by_cases h₆ : z ≤ 6
  · exact ⟨3, by norm_num, z - 5, ⟨by linarith, by linarith⟩,
      .inr (.inr (.inr (.inr (.inr (.inl ⟨rfl, by ring⟩)))))⟩
  exact ⟨z - 3, ⟨by linarith, by linarith⟩, 1, by norm_num,
    .inr (.inr (.inr (.inr (.inr (.inr ⟨by linarith, rfl, by ring⟩)))))⟩

@[simp] theorem fold_zero : fold 0 0 = 0 := by norm_num [fold]
@[simp] theorem fold_four : fold 4 1 = 7 := by norm_num [fold]

end TopologyByExample.LiphamLarge
