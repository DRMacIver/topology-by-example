/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartBlend
import TopologyByExample.Theorems.FixedPointControl
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Realising a change on the core of a chart

Two maps agree except where they both land in a small chart core.
If the first is approximated by an embedding, the second can be
approximated by applying a continuous chart target to that embedding.
Points in a collar only need approximate agreement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [TopologicalSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

omit [CompactSpace X] in
/-- Uniform room between the images of two nested coordinate cubes. -/
theorem chart_gap {e : V → X} (he : IsOpenEmbedding e) {r R : ℝ} (hr : r < R) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ e '' closedBall 0 r, ∀ y,
      dist y x < δ → y ∈ e '' closedBall 0 R := by
  have hk := (isCompact_closedBall 0 r).image he.continuous
  obtain ⟨δ, hδ, hs⟩ := hk.exists_cthickening_subset_open (he.isOpenMap _ isOpen_ball)
    (image_mono (closedBall_subset_ball hr))
  exact ⟨δ, hδ, fun x hx y h ↦ image_mono ball_subset_closedBall
    (hs (mem_cthickening_of_dist_le _ _ _ _ hx h.le))⟩

/-- The two maps can differ only when both land in the closed chart
cube of radius 1/64. -/
@[expose] def CoreChange (e : V → X) (g h : P → X) : Prop :=
  ∀ x, g x ≠ h x → g x ∈ e '' closedBall 0 (1 / 64) ∧ h x ∈ e '' closedBall 0 (1 / 64)

/-- A sufficiently accurate embedding approximating the first map can
be followed by a continuous chart target to approximate the second. -/
theorem CoreChange.prepare {e : V → X} (he : IsOpenEmbedding e) {g h : P → X}
    (hh : Continuous h) (hc : CoreChange e g h) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ q : P → X, IsEmbedding q → (∀ x, dist (q x) (g x) < δ) →
      ∃ f : V → V, ChartTarget f ∧
        (∀ x y, q x = e y → dist (e (f y)) (h x) < ε) ∧
        ∀ x, q x ∉ range e → dist (q x) (h x) < ε := by
  obtain ⟨r, hr, hr'⟩ := chart_gap he (by norm_num : (1 : ℝ) / 64 < 1 / 32)
  obtain ⟨s, hs, hs'⟩ := chart_gap he (by norm_num : (1 : ℝ) / 16 < 1 / 8)
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  obtain ⟨η, hη, hu⟩ := ambient_control he hε
  obtain ⟨a, ha, ha'⟩ := uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous w.continuous) _ hη
  refine ⟨min (min r s) (min ε a), lt_min (lt_min hr hs) (lt_min hε ha), fun q hq hd ↦ ?_⟩
  have hsmall (x) (hx : g x ≠ h x) : q x ∈ e '' closedBall 0 (1 / 32) :=
    hr' _ (hc x hx).1 _ (lt_min_iff.mp (lt_min_iff.mp (hd x)).1).1
  have hout (x) (hx : q x ∉ e '' closedBall 0 (1 / 16)) : dist (q x) (h x) < ε := by
    have heq : g x = h x := by
      by_contra hn
      exact hx (image_mono (closedBall_subset_closedBall (by norm_num)) (hsmall x hn))
    rw [← heq]
    exact (lt_min_iff.mp (lt_min_iff.mp (hd x)).2).1
  let K := q ⁻¹' (e '' closedBall 0 (1 / 16))
  have hk : IsClosed K :=
    ((isCompact_closedBall _ _).image he.continuous).isClosed.preimage hq.continuous
  let := isCompact_iff_compactSpace.mp hk.isCompact
  let z (x : K) := w (q x)
  let u (x : K) := w (h x)
  have hz (x : K) : e (z x) = q x := by
    obtain ⟨y, hy, heq⟩ := x.property
    unfold z
    rw [← heq, hw y (closedBall_subset_closedBall (by norm_num) hy)]
  have hh' (x : K) : h x ∈ e '' closedBall 0 (1 / 8) := by
    by_cases hn : g x = h x
    · apply hs' _ x.property
      rw [← hn, dist_comm]
      exact (lt_min_iff.mp (lt_min_iff.mp (hd x)).1).2
    exact image_mono (closedBall_subset_closedBall (by norm_num)) (hc x hn).2
  have hu' (x : K) : ‖u x‖ ≤ 1 / 8 ∧ e (u x) = h x := by
    obtain ⟨y, hy, heq⟩ := hh' x
    unfold u
    rw [← heq, hw y (closedBall_subset_closedBall (by norm_num) hy)]
    exact ⟨mem_closedBall_zero_iff.mp hy, rfl⟩
  have hz' : IsClosedEmbedding z :=
    (w.continuous.comp (hq.continuous.comp continuous_subtypeVal)).isClosedEmbedding
      (fun x y heq ↦ Subtype.ext (hq.injective ((hz x).symm.trans
        ((congrArg e heq).trans (hz y)))))
  obtain ⟨f, hf, hfix, hinner, hbound⟩ := blend_chart_target hz'
    (show Continuous u from w.continuous.comp (hh.comp continuous_subtypeVal))
    (fun x ↦ (hu' x).1)
  have hgood (x : K) : dist (e (f (z x))) (h x) < ε := by
    by_cases hx : g x = h x
    · have hdist : dist (z x) (u x) < η := by
        unfold z u
        rw [← hx]
        exact ha' (lt_min_iff.mp (lt_min_iff.mp (hd x)).2).2
      rw [← (hu' x).2]
      exact hu _ _ ((hu' x).1.trans (by norm_num))
        ((dist_eq_norm _ _).symm.trans_lt ((hbound x).trans_lt hdist))
    have hm : z x ∈ closedBall 0 (1 / 32) :=
      he.injective.mem_set_image.mp ((hz x).symm ▸ hsmall x hx)
    rw [hinner x (mem_closedBall_zero_iff.mp hm), (hu' x).2, dist_self]
    exact hε
  refine ⟨f, hf, fun x y heq ↦ ?_, fun x hx ↦ hout x fun h ↦ hx (image_subset_range _ _ h)⟩
  by_cases hx : x ∈ K
  · have hy : z ⟨x, hx⟩ = y := he.injective ((hz ⟨x, hx⟩).trans heq)
    rw [← hy]
    exact hgood ⟨x, hx⟩
  have hy : 1 / 16 ≤ ‖y‖ := le_of_not_gt fun h ↦ hx ⟨y, mem_closedBall_zero_iff.mpr h.le,
    heq.symm⟩
  rw [hfix y hy, ← heq]
  exact hout x hx

end TopologyByExample.FixedPointIndex
