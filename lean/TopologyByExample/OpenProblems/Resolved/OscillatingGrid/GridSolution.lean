/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.OscillatingGrid.Strong
public import TopologyByExample.OpenProblems.Resolved.OscillatingGrid.Approx

/-!
# A strongly zero-dimensional space without a proximal selector

As in TBE-OP-4281, the limit fibers move continuously in the proximal topology. The
oscillation restriction keeps the space strongly zero-dimensional and still permits
arbitrarily accurate motion of each point to a nearby fiber. A selector would yield
a continuous section of limit evaluation over the connected real line.

The continuity of the limit fibres and the use of a section over the real line are adapted from
Lucas Wiman's solution of TBE-OP-4281 in
`TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2`, written by Claude (Anthropic's AI
model) with a construction and proof by Codex (OpenAI's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillatingGrid

open TopologicalSpace

open RecentProgress3Part2

/-- The nonempty closed set of paths with a prescribed limit. -/
def levelSet (t : ℝ) : VietorisHyperspace Path :=
  ⟨{x | value x = t}, isClosed_eq value_cont continuous_const, onto t⟩

/-- Points in a nearby fiber are approximated within a given radius. -/
theorem close_point {s t r : ℝ} (h : dist t s < r) (x : Path) (hx : x ∈ (levelSet s).val) :
    ∃ y ∈ (levelSet t).val, dist y x < r := by
  obtain ⟨y, hy, hh⟩ := move x t ((r - dist t s) / 2) (half_pos (sub_pos.mpr h))
  change value x = s at hx
  rw [hx] at hh
  exact ⟨y, hy, by linarith⟩

/-- The limit fibers are continuous for the metric-proximal topology. -/
theorem proximal :
    @Continuous ℝ (VietorisHyperspace Path) _ (proximalHyperTopology Path) levelSet := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ (⟨U, ho, rfl⟩ | ⟨U, _, rfl⟩)
  · refine Metric.isOpen_iff.mpr ?_
    rintro s ⟨x, hx, hu⟩
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp ho x hu
    refine ⟨r, hr, fun t ht => ?_⟩
    obtain ⟨y, hy, hdist⟩ := close_point (t := t) (r := r) ht x hx
    exact ⟨y, hy, hsub hdist⟩
  · refine Metric.isOpen_iff.mpr ?_
    rintro s ⟨r, hr, ha⟩
    refine ⟨r / 2, half_pos hr, fun t ht => ⟨r / 2, half_pos hr, fun y hy b hb => ?_⟩⟩
    have hst : dist s t < r / 2 := by rwa [dist_comm]
    obtain ⟨x, hx, hd⟩ := close_point hst y hy
    linarith [ha x hx b hb, dist_triangle x y b]

/-- A continuous path of grid sequences cannot change any of its finite coordinates. -/
theorem coordinate_constant (g : ℝ → Path) (hg : Continuous g) (n : ℕ) (t : ℝ) :
    (g t).val n = (g 0).val n := by
  let S := {t : ℝ | (g t).val n = (g 0).val n}
  have hc : IsClopen S := by
    constructor
    · refine isClosed_eq ?_ continuous_const
      exact (continuous_eval_const _).comp (continuous_subtypeVal.comp hg)
    · refine isOpen_iff_mem_nhds.mpr fun t ht => ?_
      filter_upwards [(hg.tendsto t).eventually (fixed (g t) n)] with s hs using hs.trans ht
  exact show t ∈ S by rw [hc.eq_univ ⟨0, rfl⟩]; exact mem_univ _

/-- A compatible complete metric and strong zero-dimensionality do not suffice for
a continuous selector in the given metric-proximal hyperspace topology. -/
theorem op4282 : ¬ CostantiniGutevStronglyZdCompleteMetricTotallyDDisconnectedProximal := by
  intro h
  obtain ⟨s, hs, hmem⟩ := h Path strong completely_metrizable separated
  let g (t : ℝ) := s (levelSet t)
  have hg : Continuous g := @Continuous.comp _ _ _ _ (proximalHyperTopology Path) _ _ _
    hs proximal
  have ht (t : ℝ) : Tendsto (fun n : ℕ => (g t).val n) atTop (𝓝 t) := by
    have he : value (g t) = t := hmem (levelSet t)
    have hc := converge (g t)
    rwa [he] at hc
  have hf : Tendsto (fun n : ℕ => (g 1).val n) atTop (𝓝 0) :=
    (ht 0).congr' (Eventually.of_forall fun n => (coordinate_constant g hg n 1).symm)
  exact zero_ne_one (tendsto_nhds_unique hf (ht 1))

end TopologyByExample.OpenProblems.Resolved.OscillatingGrid
