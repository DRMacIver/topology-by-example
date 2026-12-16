/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Polish.Bundle01
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A common point of continuity for limits on a Polish subspace

Fix one coordinate and one positive radius. The closed sets on which a
tail of the approximants stays in a fixed closed ball with rational centre
cover the subspace. The union of their relative interiors is dense by
Baire's theorem. Applying it again over all coordinates and a sequence of
radii tending to zero gives the common point of continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.Conj5Spikes

/-- Countably many pointwise limits of continuous real functions on a
nonempty Gδ subspace of a Polish space share a point of relative continuity. -/
theorem exists_continuousWithinAt {X ι : Type*} [MetricSpace X] [PolishSpace X] [Countable ι]
    {S : Set X} (hs : IsGδ S) (hn : S.Nonempty) {u : ι → ℕ → X → ℝ} {f : ι → X → ℝ}
    (hu : ∀ i n, Continuous (u i n))
    (ht : ∀ x ∈ S, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (f i x))) :
    ∃ x ∈ S, ∀ i, ContinuousWithinAt (f i) S x := by
  let : PolishSpace S := hs.polishSpace
  let : Nonempty S := hn.to_subtype
  let r (k : ℕ) : ℝ := 1 / (k + 1 : ℝ)
  let C (i : ι) (k : ℕ) (p : ℚ × ℕ) : Set S :=
    ⋂ n ≥ p.2, (fun x : S ↦ u i n x.val) ⁻¹' closedBall (p.1 : ℝ) (r k)
  have hclosed (i : ι) (k : ℕ) (p : ℚ × ℕ) : IsClosed (C i k p) :=
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_closedBall.preimage ((hu i n).comp continuous_subtypeVal)
  have hcover (i : ι) (k : ℕ) : ⋃ p, C i k p = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨q, hq⟩ := exists_rat_near (f i x.val) (show 0 < r k by unfold r; positivity)
    have hmem : f i x.val ∈ ball (q : ℝ) (r k) := by rwa [mem_ball, Real.dist_eq]
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((ht x.val x.property i).eventually (isOpen_ball.eventually_mem hmem))
    exact mem_iUnion.mpr ⟨(q, N), mem_iInter₂.mpr fun n h ↦ ball_subset_closedBall (hN n h)⟩
  let G (a : ι × ℕ) : Set S := ⋃ p, interior (C a.1 a.2 p)
  have hopen (a : ι × ℕ) : IsOpen (G a) := isOpen_iUnion fun _ ↦ isOpen_interior
  have hdense (a : ι × ℕ) : Dense (G a) :=
    dense_iUnion_interior_of_closed (hclosed a.1 a.2) (hcover a.1 a.2)
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hopen hdense).nonempty
  refine ⟨x.val, x.property, fun i ↦ ?_⟩
  apply (continuousWithinAt_iff_continuousAt_domRestrict _ x.property).mpr
  apply Metric.continuousAt_iff'.mpr
  intro ε hε
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨p, hp⟩ := mem_iUnion.mp (mem_iInter.mp hx (i, k))
  have bound (y : S) (hy : y ∈ C i k p) : dist (f i y.val) (p.1 : ℝ) ≤ r k :=
    isClosed_closedBall.mem_of_tendsto (ht y.val y.property i)
      (eventually_atTop.mpr ⟨p.2, fun n hn ↦ mem_iInter₂.mp hy n hn⟩)
  filter_upwards [mem_interior_iff_mem_nhds.mp hp] with y hy
  exact (dist_triangle_right (f i y.val) (f i x.val) (p.1 : ℝ)).trans_lt
    ((add_lt_add ((bound y hy).trans_lt hk)
      ((bound x (interior_subset hp)).trans_lt hk)).trans_eq (add_halves ε))

end TopologyByExample.Conj5Spikes
