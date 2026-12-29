/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Replace
public import TopologyByExample.Theorems.FixedPointAxisSegment
import Mathlib.Tactic.Linarith

/-!
# A matching patch with protected endpoint boxes

Remove the horizontal edge, the other fixed points and small closed
boxes at the two endpoints. On the upper graph the box parameters
are exactly the horizontal parameters within the chosen radius.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

theorem Ready.top_clear (h : Ready f e F) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) :
    (s, tent s, 0) ∉ axisSegment n ∧ (s, tent s, 0) ∉ F := by
  refine ⟨?_, h.upper_clear (Ioo_subset_Icc_self hs)⟩
  rintro ⟨t, _, ht⟩
  exact above h.chart hs (congrArg e ht.symm)

theorem top_distance {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    dist ((s, tent s, 0) : Space n) (0, 0, 0) = s ∧
      dist ((s, tent s, 0) : Space n) (1, 0, 0) = 1 - s := by
  have hl : tent s ≤ s := (min_le_left _ _).trans (by linarith [hs.1])
  have hr : tent s ≤ 1 - s := (min_le_right _ _).trans (by linarith [hs.2])
  simp only [Prod.dist_eq, Real.dist_eq, dist_self, sub_zero, abs_of_nonneg hs.1,
    abs_of_nonneg (tent_nonneg hs), abs_of_nonpos (sub_nonpos.mpr hs.2), neg_sub,
    max_eq_left (tent_nonneg hs), max_eq_left hl, max_eq_left hr, and_self]

theorem Ready.top_allowed (h : Ready f e F) {r : ℝ} (hr : 0 < r)
    {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    e (s, tent s, 0) ∈ e '' boxPatch F r ↔ s ∈ Ioo r (1 - r) := by
  rw [h.chart.injective.mem_set_image, mem_boxPatch, (top_distance (n := n) hs).1,
    (top_distance (n := n) hs).2]
  constructor
  · exact fun hu ↦ ⟨hu.2.2.1, by linarith [hu.2.2.2]⟩
  intro hi
  have hc := h.top_clear (s := s) ⟨hr.trans hi.1, by linarith [hi.2]⟩
  exact ⟨hc.1, hc.2, hi.1, by linarith [hi.2]⟩

end TopologyByExample.FixedPointIndex.Cancellation
