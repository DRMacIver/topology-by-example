/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionStaircase
public import TopologyByExample.Spaces.LeftDeletionMeasure
public import TopologyByExample.Spaces.LeftDeletionVanMill

/-!
# The compact trace is null

Each of its two covering copies contracts distances by three, so
subadditivity bounds its measure by two thirds of itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open MeasureTheory Measure
open scoped ENNReal NNReal

theorem measure_third (a : ℝ) :
    volume ((fun t ↦ (t + a) / 3) '' trace) ≤ (1 / 3 : ℝ≥0∞) * volume trace := by
  have hl : LipschitzWith (1 / 3) (fun t : ℝ ↦ (t + a) / 3) := by
    rw [lipschitzWith_iff_dist_le_mul]
    intro x y
    norm_num [Real.dist_eq, ← sub_div, abs_div]
    exact le_of_eq (by ring)
  simpa using hl.hausdorffMeasure_image_le zero_le_one trace

theorem null_trace : volume trace = 0 := by
  have h := (measure_mono trace_cover (μ := volume)).trans
    ((measure_union_le _ _).trans (add_le_add (measure_third 0) (measure_third 2)))
  have hf := compact_trace.measure_lt_top (μ := volume)
  have h' := ENNReal.toReal_mono (by finiteness) h
  rw [ENNReal.toReal_add (by finiteness) (by finiteness)] at h'
  norm_num [ENNReal.toReal_mul] at h'
  exact (ENNReal.toReal_eq_zero_iff _).mp
    (le_antisymm (by linarith) ENNReal.toReal_nonneg) |>.resolve_right hf.ne

theorem nowhere_dense_trace : IsNowhereDense trace := by
  rw [IsNowhereDense, compact_trace.isClosed.closure_eq]
  exact not_nonempty_iff_eq_empty.mp (thin_null (x := 0) (F := trace)
    null_trace isOpen_interior interior_subset)

/-- A common sufficient condition for allowing the cuts. -/
def TraceSmall (I : Rule) : Prop := ∀ x, I.small x trace

theorem trace_category : TraceSmall category :=
  fun _ ↦ nowhere_dense_trace.isMeagre

theorem trace_null : TraceSmall null :=
  fun _ ↦ null_trace

theorem trace_vanMill : TraceSmall vanMill := by
  intro x
  change Dyadic.cost x trace < ∞
  rw [Dyadic.cost_null x null_trace]
  exact ENNReal.zero_lt_top

end TopologyByExample.LeftDeletion
