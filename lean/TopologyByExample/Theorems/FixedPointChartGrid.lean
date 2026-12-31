/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGrid
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Sigma

/-!
# Refining disjoint chart regions by small cubes

Apply the grid construction separately in each of finitely many disjoint
open sets. All selected cubes lie inside their prescribed open sets.
Their interiors are pairwise disjoint, and the union of their closures
contains a neighbourhood of the initial compact pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => Fin m → ℝ

private theorem grid_in_chart {e : V → X} (he : IsOpenEmbedding e)
    {K W : Set X} (hK : IsCompact K) (hW : IsOpen W) (hs : K ⊆ W)
    (hu : W ⊆ e '' ball 0 (1 / 2)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (r : ℝ) (s : Finset (V)), 0 < r ∧
      K ⊆ interior (e '' (⋃ p ∈ s, closedBall p r)) ∧
      (∀ p ∈ s, closedBall p r ⊆ ball 0 (1 / 2) ∧ e '' closedBall p r ⊆ W) ∧
      (∀ p ∈ s, ∀ x ∈ closedBall p r, ∀ y ∈ closedBall p r, dist (e x) (e y) < ε) ∧
      (s : Set (V)).PairwiseDisjoint (fun p ↦ ball p r) := by
  have hkr : K ⊆ range e := (hs.trans hu).trans (image_subset_range _ _)
  have hk : IsCompact (e ⁻¹' K) := he.isEmbedding.isCompact_iff.mpr
    ((image_preimage_eq_of_subset hkr).symm ▸ hK)
  let U := ball (0 : V) (1 / 2) ∩ e ⁻¹' W
  have hU : IsOpen U := isOpen_ball.inter (hW.preimage he.continuous)
  have hc : e ⁻¹' K ⊆ U := fun _ hx ↦
    ⟨he.injective.mem_set_image.mp (hu (hs hx)), hs hx⟩
  obtain ⟨a, ha, hd⟩ := uniformContinuousOn_iff.mp
    ((isCompact_closedBall 0 (1 / 2)).uniformContinuousOn_of_continuous he.continuous.continuousOn)
    ε hε
  obtain ⟨r, hr, hra, s, hcov, hsu, hdis⟩ := finite_grid hk hU hc (half_pos ha)
  refine ⟨r, s, hr, ?_, fun p hp ↦ ?_, fun p hp x hx y hy ↦ ?_, hdis⟩
  · rw [← image_preimage_eq_of_subset hkr]
    exact (image_mono hcov).trans (he.isOpenMap.image_interior_subset _)
  · exact ⟨(hsu p hp).trans inter_subset_left,
      image_subset_iff.mpr ((hsu p hp).trans inter_subset_right)⟩
  · refine hd x (ball_subset_closedBall (hsu p hp hx).1)
      y (ball_subset_closedBall (hsu p hp hy).1) ?_
    exact (dist_triangle_right x y p).trans_lt
      ((add_le_add (mem_closedBall.mp hx) (mem_closedBall.mp hy)).trans_lt
        ((add_lt_add hra hra).trans_eq (add_halves a)))

/-- Disjoint open chart regions containing compact pieces may be refined by
finitely many small closed cubes with pairwise disjoint interiors. -/
theorem chart_grid {ι : Type} [Finite ι] (e : ι → (V) → X) (he : ∀ i, IsOpenEmbedding (e i))
    {K : Set X} {W : ι → Set X} (hW : ∀ i, IsOpen (W i) ∧ W i ⊆ e i '' ball 0 (1 / 2))
    (hD : ∀ i j, i ≠ j → Disjoint (W i) (W j)) (hc : ∀ x ∈ K, ∃ i, x ∈ W i)
    (hK : ∀ i, IsCompact (K ∩ W i)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (n : ℕ) (u : Fin n → ι) (p : Fin n → (V)) (r : Fin n → ℝ),
      (∀ j, 0 < r j ∧ closedBall (p j) (r j) ⊆ ball 0 (1 / 2)) ∧
      (∀ j, ∀ x ∈ closedBall (p j) (r j), ∀ y ∈ closedBall (p j) (r j),
        dist (e (u j) x) (e (u j) y) < ε) ∧
      (∀ j k, j ≠ k → Disjoint (e (u j) '' ball (p j) (r j)) (e (u k) '' ball (p k) (r k))) ∧
      K ⊆ interior (⋃ j, e (u j) '' closedBall (p j) (r j)) := by
  classical
  let := Fintype.ofFinite ι
  choose r s hr hcov hs hsmall hdis using fun i ↦ grid_in_chart (he i) (hK i)
    (hW i).1 inter_subset_right (hW i).2 hε
  let J := Σ i, ↥(s i)
  have hside (i) (p : s i) : e i '' ball p.val (r i) ⊆ W i :=
    (image_mono ball_subset_closedBall).trans (hs i _ p.property).2
  have hd (a b : J) (hab : a ≠ b) :
      Disjoint (e a.1 '' ball a.2.val (r a.1)) (e b.1 '' ball b.2.val (r b.1)) := by
    obtain ⟨i, p⟩ := a
    obtain ⟨j, q⟩ := b
    by_cases hij : i = j
    · subst j
      exact disjoint_image_of_injective (he i).injective (hdis i p.property q.property
        (fun heq ↦ hab (congrArg (Sigma.mk i) (Subtype.ext heq))))
    · exact (hD i j hij).mono (hside i p) (hside j q)
  let l := (Fintype.equivFin J).symm
  let u := fun j ↦ (l j).1
  let p := fun j ↦ (l j).2.val
  refine ⟨_, u, p, fun j ↦ r (u j), fun j ↦ ⟨hr _, (hs _ _ (l j).2.property).1⟩,
    fun j ↦ hsmall _ _ (l j).2.property, fun j k h ↦ hd _ _ (l.injective.ne h), ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := hc x hx
  refine interior_mono ?_ (hcov i ⟨hx, hi⟩)
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hy
  obtain ⟨j, hj⟩ := l.surjective ⟨i, z, hz⟩
  refine mem_iUnion.mpr ⟨j, ?_⟩
  change e i y ∈ e (l j).1 '' closedBall (l j).2.val (r (l j).1)
  rw [hj]
  exact mem_image_of_mem _ hyz

end TopologyByExample.FixedPointIndex
