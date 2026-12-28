/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPlacementBoxes
public import TopologyByExample.Theorems.FixedPointTame
import TopologyByExample.Theorems.FixedPointBoxCompression
import TopologyByExample.Theorems.FixedPointDense
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Refining finite placement in a manifold

First put finitely many chart centres in the perfect target. Then shrink
the compact portions of their boxes into neighbourhoods of the centres.
The original boxes control the inverse change and the neighbourhoods
control the forward change at the next stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] {K P : Set X}
local notation "V" => Fin m → ℝ

private theorem small_subbox {e : V → X} (he : IsOpenEmbedding e) {δ : ℝ} (hδ : 0 < δ) :
    ∃ f : (V) → X, IsOpenEmbedding f ∧ f 0 = e 0 ∧ f '' ball 0 1 ⊆ e '' ball 0 1 ∧
      ∀ x ∈ f '' ball 0 1, ∀ y ∈ f '' ball 0 1, dist x y < δ := by
  have hu : IsOpen (e ⁻¹' ball (e 0) (δ / 2)) := isOpen_ball.preimage he.continuous
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp hu 0 (mem_ball_self (half_pos hδ))
  obtain ⟨f, hf, hc, heq⟩ := unit_chart_box he 0 (lt_min one_pos hr)
  refine ⟨f, hf, hc, ?_⟩
  rw [heq]
  have h := image_subset_iff.mpr ((ball_subset_ball (min_le_right (1 : ℝ) r)).trans hs)
  exact ⟨image_mono (ball_subset_ball (min_le_left _ _)), fun x hx y hy ↦
    (dist_triangle_right x y (e 0)).trans_lt
      ((add_lt_add (mem_ball.mp (h hx)) (mem_ball.mp (h hy))).trans_eq (add_halves δ))⟩

variable [CompactSpace X]

/-- One can refine finite placement into a perfect set at the cost of at most
twice the original tolerance. -/
theorem FinitePlacement.refine (hm : 1 < m) (hp : Perfect P)
    (hk : IsCompact K) (hbox : HasSmallChartBoxes m K)
    {g : X ≃ₜ X} {ε : ℝ} (hε : 0 < ε) (h : FinitePlacement K P g ε)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ q : X ≃ₜ X, dist (mapPair q) (mapPair g) < 2 * ε ∧ FinitePlacement K P q δ := by
  obtain ⟨U, hu, hku, hmove⟩ := h
  obtain ⟨a, ha, hsub⟩ := hk.exists_cthickening_subset_open hu hku
  obtain ⟨b, hb, hnear⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) ε hε
  let η := min (min a b) (min ε δ)
  have hη : 0 < η := lt_min (lt_min ha hb) (lt_min hε hδ)
  obtain ⟨n, e, he, hdis, hdiam, hc⟩ := hbox _ hη
  let B (i) := e i '' ball 0 1
  have ho (i) : IsOpen (B i) := (he i).isOpenMap _ isOpen_ball
  have hz (i) : e i 0 ∈ B i := mem_image_of_mem _ (mem_ball_self one_pos)
  obtain ⟨q, hq, hP⟩ := hmove _ (finite_range fun i ↦ e i 0)
  have hq' := (mapPair_dist_lt_iff hε).mp hq
  choose f hf h₀ hs hsmall using fun i ↦
    small_subbox (q.isOpenEmbedding.comp (he i)) hδ
  let W (i) := f i '' ball 0 1
  have hW (i) : IsOpen (W i) := (hf i).isOpenMap _ isOpen_ball
  have hw (i) : W i ⊆ q '' B i := by
    unfold B
    rw [← image_comp]
    exact hs i
  have hctr (i) : e i 0 ∈ q ⁻¹' W i := ⟨0, mem_ball_self one_pos, h₀ i⟩
  have hpiece := compact_piece_of_disjoint_cover hk ho hdis hc
  choose ψ hψ hm' using fun i ↦ compress_chart_compact (he i) (hpiece i)
    inter_subset_right ((hW i).preimage q.continuous) (hctr i)
  obtain ⟨σ, hσ, heq⟩ := combine_supported hdis hψ Finset.univ
  have hpres (i) : σ '' B i = B i := by
    exact (image_congr (show EqOn σ (ψ i) (B i) from heq i (Finset.mem_univ _))).trans
      (image_of_supported (ψ i) (hψ i))
  have hdist (x : X) : dist (σ x) x < η := by
    by_cases h : ∃ i, x ∈ B i
    · obtain ⟨i, hi⟩ := h
      exact hdiam i _ ((hpres i).le (mem_image_of_mem _ hi)) x hi
    · rw [hσ x (fun i _ hi ↦ h ⟨i, hi⟩), dist_self]
      exact hη
  refine ⟨σ.trans q, ?_, ?_⟩
  · rw [two_mul]
    refine (mapPair_dist_lt_iff (add_pos hε hε)).mpr ⟨fun x ↦ ?_, fun y ↦ ?_⟩
    · have h' := hnear (a := σ x) (b := x) ((lt_min_iff.mp (lt_min_iff.mp (hdist x)).1).2)
      exact (dist_triangle _ (g (σ x)) _).trans_lt (add_lt_add (hq'.1 _) h')
    · have h' : dist (σ.symm (q.symm y)) (q.symm y) < ε := by
        rw [dist_comm]
        simpa only [σ.apply_symm_apply] using
          (lt_min_iff.mp (lt_min_iff.mp (hdist (σ.symm (q.symm y)))).2).1
      exact (dist_triangle _ (q.symm y) _).trans_lt (add_lt_add h' (hq'.2 _))
  · refine finitePlacement_of_boxes hm hp hδ hf (fun i j hij ↦ ?_)
      (fun i x hx y hy ↦ ?_) (fun x hx ↦ ?_)
    · exact (disjoint_image_of_injective q.injective (hdis i j hij)).mono (hw i) (hw j)
    · have hi : MapsTo (σ.trans q).symm (W i) (B i) := by
        rintro y hy
        have h' : W i ⊆ (σ.trans q) '' B i := by
          change W i ⊆ (q ∘ σ) '' B i
          rw [image_comp, hpres]
          exact hw i
        obtain ⟨z, hz, rfl⟩ := h' hy
        rwa [Homeomorph.symm_apply_apply]
      exact ⟨hsmall i x hx y hy,
        (lt_min_iff.mp (lt_min_iff.mp (hdiam i _ (hi hx) _ (hi hy))).2).2⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
      have hctr' : e i 0 ∈ U := hsub (mem_cthickening_of_dist_le _ x _ _ hx
        (lt_min_iff.mp (lt_min_iff.mp (hdiam i _ (hz i) x hi)).1).1.le)
      refine ⟨i, ?_, (h₀ i).symm ▸ hP (show e i 0 ∈ range (fun j ↦ e j 0) ∩ U from
        ⟨mem_range_self i, hctr'⟩)⟩
      change q (σ x) ∈ W i
      rw [heq i (Finset.mem_univ _) x hi]
      exact hm' i ⟨hx, hi⟩

end TopologyByExample.FixedPointIndex
