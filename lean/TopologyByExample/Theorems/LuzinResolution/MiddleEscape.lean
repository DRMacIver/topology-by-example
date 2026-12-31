/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Middle
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith

/-!
# Escaping through a deleted endpoint of a fibre

For every site in the interval the section has a self-map
with no fixed point. Its image lies on a straight ray at
positive height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

variable {E : Set ℝ} (x : E)

/-- A continuous positive function detecting nearness to the deleted endpoint. -/
noncomputable def deficit (p : Section E) :=
  v p.val + |t p.val - x| + |z x p.val - 1|

theorem positive_deficit (p : Section E) : 0 < deficit x p := by
  by_cases hp : Over p.val x
  · simp [deficit, hp.1, hp.2, p.property _ hp]
  exact add_pos_of_pos_of_nonneg (denominator_pos hp) (abs_nonneg _)

/-- Move to a positive height strictly smaller than this deficit.
On the image ray the deficit equals the height. -/
theorem no_fixed (hx : |(x : ℝ)| ≤ 1) : ¬FixedPointProperty (Section E) := by
  intro hf
  let d (p : Section E) := min 1 (deficit x p / 2)
  have hd (p) : 0 < d p := lt_min zero_lt_one (half_pos (positive_deficit x p))
  have hc : Continuous d := by unfold d deficit; fun_prop
  have hg (p) : Good (x, d p, d p) :=
    ⟨hx, (abs_of_pos (hd p)).le, min_le_left _ _⟩
  let f (p) := up E (x, d p, d p) (hg p)
  have hfc : Continuous f :=
    continuous_positive (continuous_const.prodMk (hc.prodMk hc)) hd
  let g (p) : Section E := ⟨f p, positive (hd p)⟩
  obtain ⟨p, he⟩ := hf.out g (hfc.subtype_mk _)
  have hz : z x (f p) = 1 := by
    have hh := law x (f p)
    change (d p + |(x : ℝ) - x|) * _ = d p + signal x x at hh
    simp [signal] at hh
    exact mul_left_cancel₀ (hd p).ne' (hh.trans (mul_one _).symm)
  have he' : deficit x (g p) = d p := by
    change d p + |(x : ℝ) - x| + |z x (f p) - 1| = d p
    simp [hz]
  rw [he] at he'
  exact ((min_le_right 1 _).trans_lt (half_lt_self (positive_deficit x p))).ne he'.symm

end Midpoint

end TopologyByExample.LuzinResolution
