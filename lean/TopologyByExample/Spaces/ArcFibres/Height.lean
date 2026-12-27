/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Threads

/-!
# The continuous limit of the coordinate projections

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

theorem radius_bound_zero : Tendsto (fun n ↦ 2 * radius n) atTop (𝓝 0) := by
  simpa using rad_zero.const_mul 2

theorem converges (x : Space) : ∃ t : I, Tendsto (fun n ↦ coord n x) atTop (𝓝 t) := by
  apply cauchySeq_tendsto_of_complete
  refine cauchySeq_of_le_tendsto_0' _ ?_ radius_bound_zero
  exact fun _ m h ↦ (thread_dist x h).trans (sub_le_self _ (by linarith [rad_pos m]))

/-- Height in the interval of fibres. -/
def height (x : Space) : I := (converges x).choose

theorem tendsto_height (x : Space) : Tendsto (fun n ↦ coord n x) atTop (𝓝 (height x)) :=
  (converges x).choose_spec

theorem dist_height (x : Space) (n : ℕ) : dist (coord n x) (height x) ≤ 2 * radius n := by
  refine le_of_tendsto (tendsto_const_nhds.dist (tendsto_height x)) ?_
  filter_upwards [eventually_ge_atTop n] with m hm
  exact (thread_dist x hm).trans (sub_le_self _ (by linarith [rad_pos m]))

theorem height_continuous : Continuous height := by
  have h : TendstoUniformly (fun n x ↦ coord n x) height atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε ↦ ?_
    filter_upwards [radius_bound_zero.eventually (gt_mem_nhds hε)] with n hn x
    exact (dist_comm _ _).trans_lt ((dist_height x n).trans_lt hn)
  exact h.continuous (Eventually.of_forall fun n ↦ (coord n).continuous).frequently

/-- A full thread is determined by its coordinates, even on just a tail. -/
theorem ext_tail {x y : Space} (h : ∀ᶠ n in atTop, coord n x = coord n y) : x = y := by
  refine Subtype.ext (funext fun k ↦ ?_)
  obtain ⟨n, he, hn⟩ := (h.and (eventually_ge_atTop k)).exists
  change coord k x = coord k y
  rw [← prev_coord hn x, ← prev_coord hn y, he]

end TopologyByExample.ArcFibres
