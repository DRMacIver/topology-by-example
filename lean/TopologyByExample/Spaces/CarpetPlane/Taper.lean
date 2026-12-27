/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.CompactChanges
import Mathlib.Tactic.Linarith

/-!
# Tapering the displacement of a vertical change

The two functions obtained by adding and subtracting the tapered displacement from
the vertical coordinate are themselves strictly increasing along vertical lines. Clipping
between them produces an elementary change supported inside the chosen ball.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

variable (c : P) (r : ℝ)

/-- The allowed displacement decreases to zero at the boundary of a square. -/
def taper (z : P) : ℝ := max (r - dist z c) 0 / 2

theorem continuous_taper : Continuous (taper c r) :=
  ((continuous_const.sub (continuous_id.dist continuous_const)).max continuous_const).div_const _

theorem taper_nonneg (z : P) : 0 ≤ taper c r z := div_nonneg (le_max_right _ _) (by norm_num)

variable {c r} {x y : P}

theorem taper_eq (h : x ∈ ball c r) : taper c r x = (r - dist x c) / 2 := by
  rw [taper, max_eq_left (sub_nonneg.mpr (mem_ball.mp h).le)]

theorem taper_zero (h : x ∉ ball c r) : taper c r x = 0 := by
  rw [taper, max_eq_right (sub_nonpos.mpr (le_of_not_gt h)), zero_div]

theorem taper_pos (h : x ∈ ball c r) : 0 < taper c r x := by
  rw [taper_eq h]
  exact half_pos (sub_pos.mpr h)

theorem taper_inside (h : dist x y ≤ taper c r x) (hne : x ≠ y) :
    x ∈ ball c r ∧ y ∈ ball c r := by
  have hx : x ∈ ball c r := by
    by_contra hn
    rw [taper_zero hn] at h
    exact (dist_pos.mpr hne).not_ge h
  rw [taper_eq hx] at h
  exact ⟨hx, mem_ball.mpr (by linarith [dist_triangle y x c, dist_comm x y, mem_ball.mp hx])⟩

theorem taper_lip (c : P) (r : ℝ) (x y : P) :
    |taper c r x - taper c r y| ≤ dist x y / 2 := by
  unfold taper
  rw [← sub_div, abs_div, abs_of_pos (show (0 : ℝ) < 2 by norm_num)]
  apply div_le_div_of_nonneg_right _ (by norm_num)
  apply (abs_max_sub_max_le_abs _ _ _).trans
  rw [sub_sub_sub_cancel_left]
  exact (abs_dist_sub_le y x c).trans_eq (dist_comm y x)

/-- Clipping an increasing vertical map at the tapered bounds. -/
theorem clip (c : P) (r : ℝ) (f : P → ℝ) (hf : Continuous f)
    (hm : ∀ a, StrictMono fun y : ℝ ↦ f (a, y)) :
    ∃ g : P ≃ₜ P, Vertical g ∧ Supported (ball c r) g ∧
      (∀ z, dist z (g z) ≤ taper c r z) ∧
      ∀ z, |f z - z.2| ≤ taper c r z → g z = (z.1, f z) := by
  let F (z : P) := min (max (f z) (z.2 - taper c r z)) (z.2 + taper c r z)
  have hc : Continuous F := (hf.max (continuous_snd.sub
    (continuous_taper c r))).min (continuous_snd.add (continuous_taper c r))
  have hs (z : P) (hz : z ∉ ball c r) : F z = z.2 := by
    simp only [F, taper_zero hz, sub_zero, add_zero, min_eq_right (le_max_right _ _)]
  have hmono (a : ℝ) : StrictMono fun y : ℝ ↦ F (a, y) := by
    intro x y h
    have hb := taper_lip c r (a, x) (a, y)
    rw [dist_vertical, abs_of_neg (sub_neg.mpr h), abs_le] at hb
    have hl : x - taper c r (a, x) < y - taper c r (a, y) := by linarith
    have hu : x + taper c r (a, x) < y + taper c r (a, y) := by linarith
    exact lt_min ((min_le_left _ _).trans_lt (max_lt_max (hm a h) hl))
      ((min_le_right _ _).trans_lt hu)
  obtain ⟨g, hg, he⟩ := vertical_of_continuous F hc hmono hs
  refine ⟨g, hg, ?_, ?_, ?_⟩
  · intro z hz
    rw [he, hs z hz]
  · intro z
    rw [he]
    change dist ((z.1, z.2) : P) (z.1, F z) ≤ _
    rw [dist_vertical, abs_le]
    have h₁ : F z ≤ z.2 + taper c r z := min_le_right _ _
    have h₂ : z.2 - taper c r z ≤ F z := le_min (le_max_right _ _)
      (by linarith [taper_nonneg c r z])
    constructor <;> linarith
  · intro z h
    rw [he]
    obtain ⟨h₁, h₂⟩ := abs_le.mp h
    unfold F
    rw [max_eq_left (by linarith : z.2 - taper c r z ≤ f z),
      min_eq_left (by linarith : f z ≤ z.2 + taper c r z)]

end TopologyByExample.CarpetPlane
