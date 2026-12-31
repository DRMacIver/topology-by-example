/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartLines
public import TopologyByExample.Theorems.FixedPointIsotopyChart
import TopologyByExample.Theorems.FixedPointLocalGraph
import TopologyByExample.Theorems.FixedPointControl
import Mathlib.Topology.MetricSpace.Thickening
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ambient approximation near an embedding on finitely many chart lines

A sufficiently close continuous map can be approximated by moving the
original embedding by an arbitrarily well controlled ambient isotopy.
The permitted size of the target change depends on the bound for the
motion and the chosen open neighbourhood, but the approximation error
can be chosen afterwards.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [TopologicalSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

private theorem nearby_coordinates {e : V → X} (he : IsOpenEmbedding e)
    {a : P → V} (ha : IsClosedEmbedding a) (ha' : ∀ x, ‖a x‖ < 1)
    {A : ℝ} (hA : 0 < A) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ f : P → X, Continuous f → (∀ x, dist (f x) (e (a x)) < δ) →
      ∃ g : C(V, V), ∀ x, dist (g (a x)) (a x) ≤ A ∧ ‖g (a x)‖ ≤ 1 ∧ e (g (a x)) = f x := by
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  have hk := isCompact_range (he.continuous.comp ha.continuous)
  obtain ⟨r, hr, hr'⟩ := hk.exists_cthickening_subset_open (he.isOpenMap (ball 0 1) isOpen_ball)
    (range_subset_iff.mpr fun x ↦ ⟨a x, mem_ball_zero_iff.mpr (ha' x), rfl⟩)
  obtain ⟨s, hs, hs'⟩ := uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous w.continuous) _ hA
  refine ⟨min r s, lt_min hr hs, fun f hf hnear ↦ ?_⟩
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' ha
    (⟨w ∘ f, w.continuous.comp hf⟩ : C(P, V))
  refine ⟨g, fun x ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp (hnear x)
  obtain ⟨y, hy, hy'⟩ := hr' (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self x) h₁.le)
  rw [show g (a x) = w (f x) from congrFun hg x]
  have hd := hs' h₂
  rw [hw _ (mem_closedBall_zero_iff.mpr (ha' x).le)] at hd
  refine ⟨hd.le, ?_⟩
  rw [← hy', hw y (ball_subset_closedBall hy)]
  exact ⟨(mem_ball_zero_iff.mp hy).le, rfl⟩

/-- Approximate every sufficiently small change of an embedding on finitely
many chart lines by the endpoint of an ambient isotopy. The support and
the uniform size of the isotopy may be specified in advance. -/
theorem OnChartLines.approximate_nearby (hm : 4 ≤ m) {b : P → X} (h : OnChartLines m b)
    {O : Set X} (hO : IsOpen O) (hs : range b ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ f : P → X, Continuous f → (∀ x, dist (f x) (b x) < δ) →
      ∀ τ : ℝ, 0 < τ → ∃ H : Isotopy X, (∀ t y, dist (H.map t y) y < ε) ∧
        (∀ t y, y ∉ O → H.map t y = y) ∧ ∀ x, dist (H.map 1 (b x)) (f x) < τ := by
  obtain ⟨e, a, he, ha, hG, hb⟩ := h
  let W := ball (0 : V) 1 ∩ e ⁻¹' O
  have hW : IsOpen W := isOpen_ball.inter (hO.preimage he.continuous)
  have hK : range a ⊆ W := range_subset_iff.mpr fun x ↦
    ⟨mem_ball_zero_iff.mpr (hb x).1, show e (a x) ∈ O from hs ⟨x, (hb x).2.symm⟩⟩
  have hk := isCompact_range ha.continuous
  obtain ⟨r, hr, hr'⟩ := hk.exists_cthickening_subset_open hW hK
  obtain ⟨s, hs, hs'⟩ := ambient_control he hε
  let A := min (r / 8) (s / 4)
  have hA : 0 < A := by unfold A; positivity
  have hA₁ : 8 * A ≤ r := by linarith [show A ≤ r / 8 from min_le_left _ _]
  have hA₂ : 2 * A < s := by linarith [show A ≤ s / 4 from min_le_right _ _]
  obtain ⟨δ, hδ, hd⟩ := nearby_coordinates he ha (fun x ↦ (hb x).1) hA
  refine ⟨δ, hδ, fun f hf hnear τ hτ ↦ ?_⟩
  obtain ⟨g, hg⟩ := hd f hf (fun x ↦ by rw [(hb x).2]; exact hnear x)
  have hbound : ∀ x ∈ range a, dist (g x) x ≤ A := by rintro _ ⟨x, rfl⟩; exact (hg x).1
  obtain ⟨η, hη, hu⟩ := ambient_control he hτ
  obtain ⟨F, hF, hfix, he'⟩ := hG.approximate_locally hm hk g.continuous.continuousOn
    hA hbound hη
  have hfix' (t y) (hy : y ∉ W) : F.map t y = y := by
    apply hfix
    exact fun x hx ↦ le_of_not_gt fun h ↦
      hy (hr' (mem_cthickening_of_dist_le _ _ _ _ hx (h.le.trans hA₁)))
  obtain ⟨H, hH, hH'⟩ := extend_chart_isotopy he F (fun t y hy ↦
    hfix' t y (fun h ↦ hy h.1))
  refine ⟨H, fun t y ↦ ?_, fun t y hy ↦ ?_, fun x ↦ ?_⟩
  · by_cases hy : y ∈ e '' ball 0 1
    · obtain ⟨z, hz, rfl⟩ := hy
      rw [hH]
      exact hs' z _ (mem_ball_zero_iff.mp hz).le
        ((dist_eq_norm _ _).symm.trans_lt ((hF _ _).trans_lt hA₂))
    rw [hH' t y hy, dist_self]
    exact hε
  · by_cases hz : y ∈ e '' ball 0 1
    · obtain ⟨z, -, rfl⟩ := hz
      rw [hH, hfix' t z (fun h ↦ hy h.2)]
    exact hH' _ _ hz
  · rw [← (hb x).2, hH, ← (hg x).2.2]
    exact hu _ _ (hg x).2.1 ((dist_eq_norm _ _).symm.trans_lt (he' _ (mem_range_self x)))

assert_standard_axioms OnChartLines.approximate_nearby

end TopologyByExample.FixedPointIndex
