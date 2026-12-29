/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointBoxIsotopy
import TopologyByExample.Theorems.FixedPointChartGrid
import TopologyByExample.Theorems.FixedPointPartition
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.Order.Compact

/-!
# Small isotopies with fixed points confined to disjoint chart boxes

Move the boundaries of a chart cover and then a fine grid in each chart.
This gives a finite family of pairwise disjoint closed boxes with all the
fixed points in their interiors. Throughout the isotopy, both the forward
and the inverse images of each box lie within its original chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => Fin m → ℝ

private theorem chart_margin {ι : Type} [Finite ι] {e : ι → (V) → X}
    (he : ∀ i, IsOpenEmbedding (e i)) {ε : ℝ} (hε : 0 < ε) :
    ∃ a ∈ Ioc 0 ε, ∀ i, ∀ y ∈ e i '' closedBall 0 (1 / 2), ∀ x,
      dist x y < a → x ∈ e i '' ball 0 1 := by
  have hk (i) := (isCompact_closedBall 0 (1 / 2)).image (he i).continuous
  have h (i) := (hk i).exists_cthickening_subset_open ((he i).isOpenMap _ isOpen_ball)
      (image_mono (closedBall_subset_ball (half_lt_self one_pos)))
  choose δ hδ hs using h
  obtain ⟨a, ha, heps⟩ := ((Set.finite_range δ).insert ε).isCompact.exists_isLeast
    (insert_nonempty _ _)
  have hpos : 0 < a := by
    rcases ha with rfl | ⟨i, rfl⟩
    · exact hε
    · exact hδ i
  refine ⟨a, ⟨hpos, heps (mem_insert _ _)⟩, fun i y hy x hx ↦ ?_⟩
  exact hs i (mem_cthickening_of_dist_le _ _ _ _ hy
    (hx.le.trans (heps (mem_insert_of_mem _ (mem_range_self i)))))

variable [CompactSpace X]

private theorem half_ball_cover (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ (n : ℕ) (e : Fin n → (V) → X), (∀ i, IsOpenEmbedding (e i)) ∧
      ∀ x, ∃ i, x ∈ e i '' ball 0 (1 / 2) := by
  classical
  choose e he h₀ using hc
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun x ↦ e x '' ball 0 (1 / 2)) (fun x ↦ (he x).isOpenMap _ isOpen_ball)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, 0, mem_ball_self (half_pos one_pos), h₀ x⟩)
  let l := (Fintype.equivFin ↥s).symm
  refine ⟨_, fun i ↦ e (l i), fun i ↦ he (l i), fun x ↦ ?_⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  obtain ⟨i, hi⟩ := l.surjective ⟨y, hy⟩
  refine ⟨i, ?_⟩
  change x ∈ e (l i) '' ball 0 (1 / 2)
  rw [hi]
  exact hx

/-- Every compact metric manifold of positive dimension admits an arbitrarily
small isotopy with all endpoint fixed points confined to the interiors of finitely
many disjoint closed chart boxes of arbitrarily small diameter. The entire isotopy
and its inverse carry each box within the unit ball of its own chart. -/
theorem small_isotopy_boxes [NeZero m] (hc : ∀ x : X, ∃ e : (V) → X,
    IsOpenEmbedding e ∧ e 0 = x) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∃ (n : ℕ) (e : Fin n → (V) → X) (p : Fin n → (V)) (r : Fin n → ℝ),
        (∀ i, IsOpenEmbedding (e i) ∧ 0 < r i ∧ closedBall (p i) (r i) ⊆ ball 0 (1 / 2)) ∧
        (∀ i j, i ≠ j → Disjoint (e i '' closedBall (p i) (r i))
          (e j '' closedBall (p j) (r j))) ∧
        (∀ i, ∀ x ∈ closedBall (p i) (r i), ∀ y ∈ closedBall (p i) (r i),
          dist (e i x) (e i y) < ε) ∧
        (∀ i t, MapsTo (H.map t) (e i '' closedBall (p i) (r i)) (e i '' ball 0 1) ∧
          MapsTo (H.map t).symm (e i '' closedBall (p i) (r i)) (e i '' ball 0 1)) ∧
        ∀ x, H.map 1 x = x → ∃ i, x ∈ e i '' ball (p i) (r i) := by
  obtain ⟨k, e, he, hcover⟩ := half_ball_cover hc
  obtain ⟨a, ha, hmargin⟩ := chart_margin he hε
  let U (i) := e i '' ball 0 (1 / 2)
  let B (i) := e i '' closedBall 0 (1 / 2)
  have hu (i) : IsOpen (U i) := (he i).isOpenMap _ isOpen_ball
  have hb (i) : IsCompact (B i) := (isCompact_closedBall _ _).image (he i).continuous
  have hsub (i) : U i ⊆ B i := image_mono ball_subset_closedBall
  have hm (i) : IsotopyAvoidable (B i \ U i) := by
    unfold B U
    rw [← image_sdiff (he i).injective, closedBall_sdiff_ball]
    exact avoid_onFaces_chart (he i) (isCompact_sphere _ _) (onFaces_sphere _ _)
      (sphere_subset_ball (half_lt_self one_pos))
  obtain ⟨H, hd, W, hW, hD, hcov, hK⟩ :=
    separate_by_avoidance hu hb hsub hcover hm (half_pos ha.1)
  obtain ⟨n, u, p, r, hr, hdiam, hdis, hF⟩ :=
    chart_grid e he (K := {x | H.map 1 x = x}) hW hD hcov hK hε
  obtain ⟨G, hG, b, hbs, hfix⟩ :=
    move_grid_boundaries (fun j ↦ e (u j)) (fun j ↦ he (u j)) p r hr H hF ha.1 hd
  have hs (i) : closedBall (p i) (b i) ⊆ ball (p i) (r i) :=
    closedBall_subset_ball (hbs i).2
  have hs' (i) := (hs i).trans ball_subset_closedBall
  have hsmall (i) := (hs' i).trans (hr i).2
  refine ⟨G, fun t x ↦ (hG t x).trans_le ha.2, n, fun i ↦ e (u i), p, b,
    fun i ↦ ⟨he _, (hbs i).1, hsmall i⟩, fun i j hij ↦ ?_, fun i x hx y hy ↦ ?_,
    fun i t ↦ ?_, hfix⟩
  · exact (hdis i j hij).mono (image_mono (hs i)) (image_mono (hs j))
  · exact hdiam i x (hs' i hx) y (hs' i hy)
  · have hbox := image_mono (f := e (u i)) ((hsmall i).trans ball_subset_closedBall)
    refine ⟨fun x hx ↦ hmargin _ x (hbox hx) _ (hG t x),
      fun x hx ↦ hmargin _ x (hbox hx) _ ?_⟩
    rw [dist_comm]
    simpa only [Homeomorph.apply_symm_apply] using hG t ((G.map t).symm x)

assert_standard_axioms small_isotopy_boxes

end TopologyByExample.FixedPointIndex
