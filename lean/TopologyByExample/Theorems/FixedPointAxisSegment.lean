/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripCoordinates
public import Mathlib.Analysis.Convex.Basic

/-!
# The segment and two protected endpoint boxes

Remove the unit segment on the first axis together with a finite
set and a closed maximum-norm ball at each end. In the split
coordinates this gives the permitted region for homotopies of arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

/-- The horizontal unit segment in split coordinates. -/
@[expose] def axisSegment (n : ℕ) : Set (Space n) :=
  (fun s : ℝ ↦ (s, 0, 0)) '' Icc 0 1

variable {n : ℕ}

/-- The complement of the horizontal segment, a set F and the
two closed boxes at the ends of the segment. -/
@[expose] def boxPatch (F : Set (Space n)) (r : ℝ) : Set (Space n) :=
  (axisSegment n ∪ F ∪ closedBall (0, 0, 0) r ∪ closedBall (1, 0, 0) r)ᶜ

theorem axisSegment_compact (n : ℕ) : IsCompact (axisSegment n) :=
  isCompact_Icc.image (by fun_prop : Continuous (fun s : ℝ ↦ (s, (0 : ℝ), (0 : Fin n → ℝ))))

theorem axisSegment_convex (n : ℕ) : Convex ℝ (axisSegment n) := by
  rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ a b ha hb h
  exact ⟨_, convex_Icc (𝕜 := ℝ) (0 : ℝ) 1 hs ht ha hb h, by simp⟩

theorem boxPatch_open {F : Set (Space n)} (hf : F.Finite) (r : ℝ) : IsOpen (boxPatch F r) :=
  ((((axisSegment_compact n).isClosed.union hf.isClosed).union isClosed_closedBall).union
    isClosed_closedBall).isOpen_compl

theorem mem_boxPatch {F : Set (Space n)} {r : ℝ} {x : Space n} :
    x ∈ boxPatch F r ↔ x ∉ axisSegment n ∧ x ∉ F ∧
      r < dist x (0, 0, 0) ∧ r < dist x (1, 0, 0) := by
  simp only [boxPatch, mem_compl_iff, mem_union, mem_closedBall, not_or, not_le, and_assoc]

theorem left_mem_axisSegment (n : ℕ) : (0, 0, 0) ∈ axisSegment n :=
  mem_image_of_mem _ (left_mem_Icc.mpr zero_le_one)

theorem right_mem_axisSegment (n : ℕ) : (1, 0, 0) ∈ axisSegment n :=
  mem_image_of_mem _ (right_mem_Icc.mpr zero_le_one)

end TopologyByExample.FixedPointIndex.ChartStrip
