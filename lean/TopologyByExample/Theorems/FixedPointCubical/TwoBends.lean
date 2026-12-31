/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.UnitBlock
import Mathlib.Tactic.Linarith

/-!
# Two bends of a horizontal diagonal

The two L-shaped routes around the midsection of a box have exactly
their endpoints in common.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

/-- Height of the symmetric tent on the unit interval. -/
def peak (t : ℝ) := max 0 (min t (1 - t))

theorem peak_continuous : Continuous peak := by unfold peak; fun_prop

theorem peak_nonneg (t) : 0 ≤ peak t := le_max_left _ _

theorem peak_le (ht : t ≤ 0) : peak t = 0 :=
  max_eq_left ((min_le_left _ _).trans ht)

theorem peak_ge (ht : 1 ≤ t) : peak t = 0 :=
  max_eq_left ((min_le_right _ _).trans (sub_nonpos.mpr ht))

theorem peak_spec (ht : t ∈ Icc (0 : ℝ) 1) :
    (t + peak t ∈ Icc (0 : ℝ) 1) ∧ (t - peak t ∈ Icc (0 : ℝ) 1) ∧
      (t + peak t = 1 ∨ t - peak t = 0) := by
  have hh := sub_nonneg.mpr ht.2
  unfold peak
  rw [max_eq_right (le_min ht.1 hh)]
  rcases min_choice t (1 - t) with he | he
  · simp only [he, sub_self, or_true, and_true, mem_Icc]
    constructor <;> constructor <;> linarith [ht.1, min_le_right t (1 - t)]
  simp only [he, mem_Icc]
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith [min_le_left t (1 - t)],
    by linarith⟩, .inl (by linarith)⟩

/-- Left endpoint. -/
abbrev start := vec 0 0 0

/-- Right endpoint. -/
abbrev finish := vec 1 1 0

/-- Route through `(1,0,0)`. -/
def lower (t : ℝ) := vec (t + peak t) (t - peak t) 0

/-- Route through `(0,1,0)`. -/
def upper (t : ℝ) := vec (t - peak t) (t + peak t) 0

theorem lower_continuous : Continuous lower :=
  continuous_vec (continuous_id'.add peak_continuous) (continuous_id'.sub peak_continuous)
    continuous_const

theorem upper_continuous : Continuous upper :=
  continuous_vec (continuous_id'.sub peak_continuous) (continuous_id'.add peak_continuous)
    continuous_const

theorem lower_on (ht : t ∈ Icc (0 : ℝ) 1) :
    lower t ∈ block.region ∧ (lower t 0 = 1 ∨ lower t 1 = 0) := by
  obtain ⟨a, b, e⟩ := peak_spec ht
  exact ⟨mem_block.mpr ⟨a, b, neg_nonpos.mpr zero_le_one, zero_le_one⟩, e⟩

theorem upper_on (ht : t ∈ Icc (0 : ℝ) 1) :
    upper t ∈ block.region ∧ (upper t 1 = 1 ∨ upper t 0 = 0) := by
  obtain ⟨a, b, e⟩ := peak_spec ht
  exact ⟨mem_block.mpr ⟨b, a, neg_nonpos.mpr zero_le_one, zero_le_one⟩, e⟩

theorem lower_wall (ht : t ∈ Icc (0 : ℝ) 1) : lower t ∈ frontier block.region := by
  obtain ⟨h, he | he⟩ := lower_on ht
  · exact Block.touch h 0 (.inr he)
  exact Block.touch h 1 (.inl he)

theorem upper_wall (ht : t ∈ Icc (0 : ℝ) 1) : upper t ∈ frontier block.region := by
  obtain ⟨h, he | he⟩ := upper_on ht
  · exact Block.touch h 1 (.inr he)
  exact Block.touch h 0 (.inl he)

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
