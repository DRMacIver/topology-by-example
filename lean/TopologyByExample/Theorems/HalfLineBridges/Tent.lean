/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Passages
import Mathlib.Tactic.Linarith

/-!
# The inner part of a half block

The interval of coordinates between zero and two in a left half
block avoids the second circle. The only centre that can belong
to its closure is the corresponding leaf.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace SmallArcs

open Circles Bands

/-- A tent supported on the interval from zero to two. -/
def tent (t : ℝ) := max 0 (min t (2 - t))

theorem tent_continuous : Continuous tent :=
  continuous_const.max (continuous_id.min (continuous_const.sub continuous_id))

theorem tent_range (t : ℝ) : tent t ∈ Icc (0 : ℝ) 1 := by
  refine ⟨le_max_left _ _, max_le zero_le_one ?_⟩
  rcases le_total t 1 with h | h
  · exact min_le_of_left_le h
  exact min_le_of_right_le (by linarith)

theorem tent_on {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : tent t = t :=
  (max_eq_right (show 0 ≤ min t (2 - t) from le_min ht.1 (by linarith [ht.2]))).trans
    (min_eq_left (by linarith [ht.2]))

theorem tent_off {t : ℝ} (ht : t ∉ Ioo (0 : ℝ) 2) : tent t = 0 := by
  unfold tent
  refine max_eq_left ?_
  by_cases h : t ≤ 0
  · exact min_le_of_left_le h
  exact min_le_of_right_le (sub_nonpos.mpr
    (le_of_not_gt (fun hh ↦ ht ⟨lt_of_not_ge h, hh⟩)))

variable {X : Type} (T : Layout X) [Countable T.leaf] (i : T.leaf)

/-- A chart on the first circle with the chosen half block in positive coordinates. -/
def axis := blocks T ∘ block (i, false)

theorem axis_open : IsOpenEmbedding (axis T i) :=
  (open_blocks T).comp (block_embedding _)

theorem avoids (t : ℝ) (ht : t ∈ Ioo (0 : ℝ) 2) :
    axis T i t ∉ range (bridges T) := by
  intro hv
  have ht' : t ∈ Ioo (0 : ℝ) 4 := ⟨ht.1, by linarith [ht.2]⟩
  obtain ⟨j, hj⟩ := in_half T (i, false) ht' hv
  exact (ht.2.trans (lower_gt j)).not_ge hj.1.le

theorem axis_no_centre (x : X) : embed T x ∉ range (axis T i) := by
  rintro ⟨_, he⟩
  cases he

/-- Extend the tent by zero off the chart. -/
def height (y : Space T) : ℝ := by
  classical
  exact if y ∈ range (axis T i) then tent (invFun (axis T i) y) else 0

theorem on_axis (t : ℝ) : height T i (axis T i t) = tent t := by
  classical
  rw [height, ite_eq_left (mem_range_self _), leftInverse_invFun (axis_open T i).injective]

theorem off_axis {y : Space T} (hy : y ∉ (axis T i) '' Ioo 0 2) : height T i y = 0 := by
  classical
  by_cases h : y ∈ range (axis T i)
  · obtain ⟨t, rfl⟩ := h
    rw [on_axis]
    exact tent_off (fun h ↦ hy ⟨_, h, rfl⟩)
  exact ite_eq_right h

theorem height_range (y : Space T) : height T i y ∈ Icc (0 : ℝ) 1 := by
  by_cases h : y ∈ range (axis T i)
  · obtain ⟨t, rfl⟩ := h
    rw [on_axis]
    exact tent_range t
  rw [off_axis T i (fun hh ↦ h (image_subset_range _ _ hh))]
  exact left_mem_Icc.mpr zero_le_one

end SmallArcs

end TopologyByExample.HalfLineBridges
