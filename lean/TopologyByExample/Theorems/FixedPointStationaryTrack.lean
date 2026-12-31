/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPlacement
public import TopologyByExample.Theorems.FixedPointStationaryFamily
public import TopologyByExample.Theorems.FixedPointChartArc
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# A homotopy stationary on the final fixed set

Place the fixed set on a straight chart arc. For small enough isotopies
the tracks from each of a finite disjoint family of chart boxes covering
the fixed set fit inside single charts. Replace the isotopy by a homotopy
stationary on the whole fixed set, keeping the two endpoint maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- For sufficiently small isotopies whose endpoint fixed set has
arbitrarily fine chart box covers, the endpoint is homotopic to the
identity relative to its fixed set. -/
theorem small_stationary_tracks (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ r : ℝ, 0 < r ∧ ∀ H : Isotopy X, (∀ t x, dist (H.map t x) x < r) →
      HasSmallChartBoxes m {x | H.map 1 x = x} →
      ∃ L : I × X → X, Continuous L ∧ (∀ x, L (0, x) = x) ∧
        (∀ x, L (1, x) = H.map 1 x) ∧
        ∀ x, H.map 1 x = x → ∀ t, L (t, x) = x := by
  choose e he he' using hc
  obtain ⟨δ, hδ, hd⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := X))
    (fun x ↦ (he x).isOpenMap _ (isOpen_ball (x := 0) (ε := 1)))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, 0, mem_ball_self one_pos, he' x⟩)
  refine ⟨δ / 2, half_pos hδ, fun H hh hc' ↦ ?_⟩
  obtain ⟨n, a, ha, hdis, hsm, hcov⟩ := hc' _ (half_pos hδ)
  have htrack (i : Fin n) : ∃ b : V → X, IsOpenEmbedding b ∧
      ∀ x ∈ a i '' ball 0 1, ∀ t, H.map t x ∈ b '' closedBall 0 1 := by
    obtain ⟨z, hz⟩ := hd (a i 0) (mem_univ _)
    refine ⟨e z, he z, fun x hx t ↦ image_mono ball_subset_closedBall (hz ?_)⟩
    have h₁ := hsm i x hx _ (mem_image_of_mem _ (mem_ball_self one_pos))
    exact mem_ball.mpr ((dist_triangle _ x _).trans_lt
      ((add_lt_add (hh t x) h₁).trans_eq (add_halves _)))
  have hF : IsClosed {x | H.map 1 x = x} :=
    isClosed_eq (H.map 1).continuous continuous_id
  obtain ⟨L, hl, hl₀, hl₁, hl'⟩ := stationary_on_pieces hF
    (fun i ↦ (ha i).isOpenMap _ isOpen_ball) hcov hdis H.continuous htrack
    (fun x hx ↦ Eq.trans hx (H.start x).symm)
  exact ⟨L, hl, fun x ↦ (hl₀ x).trans (H.start x), hl₁,
    fun x hx t ↦ (hl' x hx t).trans (H.start x)⟩

/-- Choose an isotopy with all endpoint fixed points on a straight arc
in some chart and a homotopy to its endpoint stationary on that set. -/
theorem stationary_on_arc [ConnectedSpace X] (hm : 1 < m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} (hv : v ≠ 0) :
    ∃ (H : Isotopy X) (L : I × X → X) (e : V → X), IsOpenEmbedding e ∧
      Continuous L ∧ (∀ x, L (0, x) = x) ∧ (∀ x, L (1, x) = H.map 1 x) ∧
      (∀ x, H.map 1 x = x → x ∈ range (chartArc e v)) ∧
      ∀ x, H.map 1 x = x → ∀ t, L (t, x) = x := by
  have : NeZero m := ⟨(zero_lt_one.trans hm).ne'⟩
  obtain ⟨r, hr, ht⟩ := small_stationary_tracks hc
  obtain ⟨H, hh, hb⟩ := small_isotopy_tame hc hr
  obtain ⟨L, hl, hl₀, hl₁, hs⟩ := ht H hh hb
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨a, ha, -⟩ := hc x
  obtain ⟨ψ, hψ⟩ := hb.place_in_perfect hm hc (H.isCompact_coincidences continuous_id)
    (chartArc.perfect ha hv) (range_nonempty _)
  refine ⟨H, L, ψ.symm ∘ a, ψ.symm.isOpenEmbedding.comp ha, hl, hl₀, hl₁, ?_, hs⟩
  intro y hy
  obtain ⟨s, hs⟩ := hψ hy
  exact ⟨s, ψ.symm_apply_eq.mpr hs⟩

end TopologyByExample.FixedPointIndex
