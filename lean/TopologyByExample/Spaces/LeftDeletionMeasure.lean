/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionCategory
public import Mathlib.MeasureTheory.Measure.Hausdorff

/-!
# Null sets and the distortion of real length

A Lipschitz constant at most two increases the outer measure of
any set by a factor of at most two. This proves the transport
condition for null deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open MeasureTheory Measure

theorem image_bound {f : ℝ → ℝ} (hl : LipschitzWith 2 f) (S : Set ℝ) :
    volume (f '' S) ≤ 2 * volume S := by
  simpa using hl.hausdorffMeasure_image_le zero_le_one S

/-- The rule allowing relatively closed Lebesgue null sets on the left. -/
noncomputable def null : Rule where
  small _ F := volume F = 0
  mono h k := measure_mono_null h k
  union h k := measure_union_null h k
  countable h := h.measure_zero volume
  proper h := (isOpen_Ioo.measure_pos volume (nonempty_Ioo.mpr h)).ne'
  transport := by
    intro x F hf h _ hl _
    exact nonpos_iff_eq_zero.mp ((image_bound hl F).trans (by simp [hf]))

theorem thin_null : Thin null :=
  fun {_ _} hf {_} ho hs hn ↦ (ho.measure_pos volume hn).ne' (measure_mono_null hs hf)

end TopologyByExample.LeftDeletion
