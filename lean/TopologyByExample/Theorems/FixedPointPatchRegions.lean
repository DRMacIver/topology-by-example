/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointTameBoxes
import TopologyByExample.Theorems.FixedPointFaceChart

/-!
# Separating chart regions inside a prescribed patch

Cover a compact subset of an open patch by finitely many smaller
chart boxes. Away from the avoidable union of their boundaries,
the rule assigning a point to its first box gives disjoint open
regions covering the original compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] {Y O : Set X}
local notation "V" => (Fin m → ℝ)

/-- Centre a chart box at the given point within any of its neighbourhoods. -/
theorem chart_box_at {x : X} (hc : ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    (ho : O ∈ 𝓝 x) :
    ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x ∧ e '' ball 0 1 ⊆ O := by
  obtain ⟨g, hg, h₀⟩ := hc
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp
    (hg.continuous.continuousAt.preimage_mem_nhds (h₀.symm ▸ ho))
  obtain ⟨e, he, hz, h⟩ := unit_chart_box hg 0 hr
  exact ⟨e, he, hz.trans h₀, h.le.trans (image_subset_iff.mpr hs)⟩

private theorem patch_cover (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    (hy : IsCompact Y) (ho : IsOpen O) (hs : Y ⊆ O) :
    ∃ (n : ℕ) (e : Fin n → V → X), (∀ i, IsOpenEmbedding (e i)) ∧
      (∀ i, e i '' ball 0 1 ⊆ O) ∧ ∀ x ∈ Y, ∃ i, x ∈ e i '' ball 0 (1 / 2) := by
  classical
  choose g hg h₀ hu using fun x : Y ↦ chart_box_at (hc x) (ho.mem_nhds (hs x.property))
  obtain ⟨s, hcov⟩ := hy.elim_finite_subcover
    (fun x ↦ g x '' ball 0 (1 / 2)) (fun x ↦ (hg x).isOpenMap _ isOpen_ball)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, 0, mem_ball_self (half_pos one_pos), h₀ _⟩)
  let l := (Fintype.equivFin ↥s).symm
  refine ⟨_, fun i ↦ g (l i), fun i ↦ hg _, fun i ↦ hu _, fun x hx ↦ ?_⟩
  obtain ⟨y, hy', hxy⟩ := mem_iUnion₂.mp (hcov hx)
  obtain ⟨i, hi⟩ := l.surjective ⟨y, hy'⟩
  refine ⟨i, ?_⟩
  change x ∈ g (l i) '' ball 0 (1 / 2)
  rw [hi]
  exact hxy

/-- Delete a compact avoidable set to cover the remainder of Y by
finitely many disjoint open regions, each in a chart box within O. -/
theorem patch_regions [NeZero m] (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    (hy : IsCompact Y) (ho : IsOpen O) (hs : Y ⊆ O) :
    ∃ (n : ℕ) (e : Fin n → V → X) (W : Fin n → Set X) (A : Set X),
      (∀ i, IsOpenEmbedding (e i)) ∧ (∀ i, e i '' ball 0 1 ⊆ O) ∧
      (∀ i, IsOpen (W i) ∧ W i ⊆ e i '' ball 0 (1 / 2)) ∧
      (∀ i j, i ≠ j → Disjoint (W i) (W j)) ∧
      IsCompact A ∧ IsotopyAvoidable A ∧ A ⊆ O ∧ Y \ A ⊆ ⋃ i, W i := by
  obtain ⟨n, e, he, heO, hcov⟩ := patch_cover hc hy ho hs
  let U i := e i '' ball 0 (1 / 2)
  let B i := e i '' closedBall 0 (1 / 2)
  let W i := U i \ ⋃ j ∈ Iio i, B j
  have hu i : IsOpen (U i) := (he i).isOpenMap _ isOpen_ball
  have hb i : IsCompact (B i) := (isCompact_closedBall _ _).image (he i).continuous
  have hw i : IsOpen (W i) := (hu i).sdiff
    ((Set.toFinite (Iio i)).isClosed_biUnion fun j _ ↦ (hb j).isClosed)
  have hlt (i j) (hij : i < j) : Disjoint (W i) (W j) :=
    disjoint_left.mpr fun _ hi hj ↦ hj.2
      (mem_iUnion₂.mpr ⟨i, hij, image_mono ball_subset_closedBall hi.1⟩)
  have hk i : IsCompact (B i \ U i) := (hb i).inter_right (hu i).isClosed_compl
  have ha i : IsotopyAvoidable (B i \ U i) := by
    unfold B U
    rw [← image_sdiff (he i).injective, closedBall_sdiff_ball]
    exact avoid_onFaces_chart (he i) (isCompact_sphere _ _) (onFaces_sphere _ _)
      (sphere_subset_ball (half_lt_self one_pos))
  let A := ⋃ i ∈ Finset.univ, B i \ U i
  refine ⟨n, e, W, A, he, heO, fun i ↦ ⟨hw i, sdiff_subset⟩,
    fun i j h ↦ (lt_or_gt_of_ne h).elim (hlt i j) (fun h ↦ (hlt j i h).symm),
    Finset.univ.finite_toSet.isCompact_biUnion (fun i _ ↦ hk i),
    IsotopyAvoidable.biUnion Finset.univ (fun i _ ↦ hk i) (fun i _ ↦ ha i),
    iUnion₂_subset (fun i _ ↦ sdiff_subset.trans
      ((image_mono (closedBall_subset_ball (half_lt_self one_pos))).trans (heO i))), ?_⟩
  rintro x ⟨hx, hx'⟩
  let s := {i | x ∈ U i}
  obtain ⟨i, hi, hmi⟩ := Set.exists_min_image s id s.toFinite (hcov x hx)
  refine mem_iUnion.mpr ⟨i, hi, fun h ↦ ?_⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
  exact hx' (mem_iUnion₂.mpr ⟨j, Finset.mem_univ _, hxj,
    fun hu' ↦ (mem_Iio.mp hj).not_ge (hmi j hu')⟩)

end TopologyByExample.FixedPointIndex
