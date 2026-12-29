/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartTarget
import Mathlib.Topology.MetricSpace.Thickening
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A chart change on an embedded compactum

Only a portion of the given compactum need lie in the chart supporting
the target. Approximate there, leaving a collar between that portion
and the unit cube where the main displacement takes place.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [TopologicalSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Approximate the action of any chart target on the given compactum.
The chart in which the compactum lies on finitely many lines may be
different from the one on which the target is prescribed. -/
theorem OnChartLines.approximate_action (hm : 4 ≤ m) {b : P → X} (hb : OnChartLines m b)
    {e : V → X} (he : IsOpenEmbedding e) {f : V → V} (hf : ChartTarget f)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t y, y ∉ range e → H.map t y = y) ∧
      ∀ x z, b x = e z → dist (H.map 1 (b x)) (e (f z)) < ε := by
  let K := b ⁻¹' (e '' closedBall 0 2)
  have hk : IsClosed K := ((isCompact_closedBall _ _).image he.continuous).isClosed.preimage
    hb.embedding.continuous
  let := isCompact_iff_compactSpace.mp hk.isCompact
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 2)
  let a (x : K) := w (b x)
  have ha : Continuous a :=
    w.continuous.comp (hb.embedding.continuous.comp continuous_subtypeVal)
  have ha' (x : K) : e (a x) = b x := by
    obtain ⟨z, hz, heq⟩ := x.property
    unfold a
    rw [← heq, hw _ hz]
  have hk₁ := (isCompact_closedBall 0 1).image he.continuous
  obtain ⟨r, hr, hr'⟩ := hk₁.exists_cthickening_subset_open (he.isOpenMap _ isOpen_ball)
      (image_mono (closedBall_subset_ball one_lt_two))
  have hb' := hb.restrict hk.isClosedEmbedding_subtypeVal
  obtain ⟨H, Q, hH, hd, hQ, hq⟩ := hb'.realise_target hm he ha ha' hf hε (lt_min hr hε)
  refine ⟨H.trans Q, fun t y hy ↦ ?_, fun x z hx ↦ ?_⟩
  · change Q.map t (H.map t y) = y
    rw [hH t y hy, hQ t y (fun h ↦ hy (image_subset_range _ _ h))]
  · change dist (Q.map 1 (H.map 1 (b x))) (e (f z)) < ε
    by_cases h : x ∈ K
    · have heq : a ⟨x, h⟩ = z := he.injective ((ha' ⟨x, h⟩).trans hx)
      rw [← heq]
      exact hq ⟨x, h⟩
    have hout : H.map 1 (b x) ∉ e '' ball 0 1 := by
      intro hh
      have hdist : dist (b x) (H.map 1 (b x)) < r := by
        rw [dist_comm]
        exact (lt_min_iff.mp (hd 1 (b x))).1
      have hmem := hr' (mem_cthickening_of_dist_le _ _ _ _
        (image_mono ball_subset_closedBall hh) hdist.le)
      exact h (image_mono ball_subset_closedBall hmem)
    have hfix : f z = z := by
      by_contra hn
      have hz : ‖z‖ ≤ 2 := (hf.2 z hn).1.trans (by norm_num)
      exact h ⟨z, mem_closedBall_zero_iff.mpr hz, hx.symm⟩
    rw [hQ 1 _ hout, hfix, ← hx]
    exact (lt_min_iff.mp (hd 1 (b x))).2

assert_standard_axioms OnChartLines.approximate_action

end TopologyByExample.FixedPointIndex
