/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLineTranslation
public import TopologyByExample.Theorems.FixedPointChartArc
public import TopologyByExample.Theorems.FixedPointNearbyChart
import TopologyByExample.Theorems.FixedPointControl
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Moving a tame compactum off a straight arc in another chart

Approximate the coordinates of the compactum in the second chart by
a map to finitely many lines, and translate the lines off the given
segment. Realise that small change by an isotopy in the original chart
to sufficient precision to retain disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [TopologicalSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

omit [CompactSpace X] in
private theorem approximate_off_line (hm : 4 ≤ m) {b : P → X} (hb : OnChartLines m b)
    (v : V) {f : P → V} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : P → V, Continuous q ∧ (∀ x, dist (q x) (f x) < ε) ∧
      ∀ x (t : ℝ), q x ≠ t • v := by
  have : NeZero m := ⟨by omega⟩
  obtain ⟨p, hp, hG, hn⟩ := hb.approximate hf (half_pos hε)
  obtain ⟨d, hd, h⟩ := hG.translate_off_plane hm v 0 (half_pos hε)
  refine ⟨fun x ↦ p x + d, hp.add continuous_const, fun x ↦ ?_, fun x t he ↦ ?_⟩
  · have hd' : dist (p x + d) (p x) < ε / 2 := by
      rw [dist_eq_norm, add_sub_cancel_left]
      exact hd
    exact (dist_triangle _ _ _).trans_lt ((add_lt_add hd' (hn x)).trans_eq (add_halves ε))
  · apply h _ (mem_range_self x)
    dsimp only at he
    rw [he]
    exact Submodule.smul_mem _ t (Submodule.subset_span (mem_insert _ _))

/-- A compactum lying on finitely many lines in one chart can be
moved off a segment of a second chart, assuming the compactum lies
inside the latter's closed coordinate cube. The motion is arbitrarily
small and can be confined to any open neighbourhood. -/
theorem OnChartLines.move_off_arc (hm : 4 ≤ m) {b : P → X} (hb : OnChartLines m b)
    {e : V → X} (he : IsOpenEmbedding e) (v : V)
    (hc : ∀ x, b x ∈ e '' closedBall 0 1)
    {O : Set X} (ho : IsOpen O) (hs : range b ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t y, dist (H.map t y) y < ε) ∧ (∀ t y, y ∉ O → H.map t y = y) ∧
      ∀ x, H.map 1 (b x) ∉ range (chartArc e v) := by
  obtain ⟨δ, hδ, hd⟩ := hb.approximate_nearby hm ho hs hε
  obtain ⟨η, hη, hu⟩ := ambient_control he hδ
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  obtain ⟨q, hq, hn, hq'⟩ := approximate_off_line hm hb v
    (w.continuous.comp hb.embedding.continuous) hη
  have hnear (x) : dist (e (q x)) (b x) < δ := by
    obtain ⟨y, hy, heq⟩ := hc x
    have h : dist (q x) (w (b x)) < η := hn x
    rw [← heq, hw y hy, dist_eq_norm] at h
    rw [← heq]
    exact hu y _ (mem_closedBall_zero_iff.mp hy) h
  have hsub : range (e ∘ q) ⊆ (range (chartArc e v))ᶜ := by
    rintro _ ⟨x, rfl⟩ ⟨t, ht⟩
    exact hq' x t (he.injective ht.symm)
  have hk := isCompact_range (he.continuous.comp hq)
  obtain ⟨τ, hτ, hτ'⟩ := hk.exists_cthickening_subset_open
    (isCompact_range (chartArc.continuous he v)).isClosed.isOpen_compl hsub
  obtain ⟨H, hH, hO, hp⟩ := hd _ (he.continuous.comp hq) hnear τ hτ
  exact ⟨H, hH, hO, fun x ↦ hτ' (mem_cthickening_of_dist_le _ _ _ _
    (mem_range_self x) (hp x).le)⟩

end TopologyByExample.FixedPointIndex
