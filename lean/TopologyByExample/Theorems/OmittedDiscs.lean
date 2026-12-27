/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedLoci
public import TopologyByExample.Theorems.BackwardSaturation
public import Mathlib.Analysis.Complex.Schwarz
import Mathlib.Tactic.Linarith

/-!
# Omitted discs and boundaries of boundedness loci

If a holomorphic family omits a disc on a neighbourhood, the
reciprocals after translation are uniformly bounded. Schwarz's
lemma prevents those reciprocals getting too small near a point
of bounded values. Thus the family is locally bounded there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {ι : Type*} {F : ι → ℂ → ℂ} {x a : ℂ} {r R : ℝ}

/-- An omitted disc propagates pointwise boundedness into a uniform
bound on a neighbourhood. No countability assumption on the family
is necessary. -/
theorem eventually_bounded_of_omits_ball (hr : 0 < r) (hR : 0 < R)
    (hd : ∀ i, DifferentiableOn ℂ (F i) (ball x R))
    (ho : ∀ i, ∀ z ∈ ball x R, F i z ∉ ball a r)
    (hx : x ∈ boundedLocus F) :
    ∃ M, ∀ᶠ z in 𝓝 x, ∀ i, ‖F i z‖ ≤ M := by
  obtain ⟨C, hC⟩ := mem_boundedLocus_iff.mp hx
  let B := max 1 (C + ‖a‖)
  let g := fun i z ↦ (F i z - a)⁻¹
  have hB : 0 < B := zero_lt_one.trans_le (le_max_left _ _)
  have hl (i) (z) (hz : z ∈ ball x R) : r ≤ ‖F i z - a‖ := by
    rw [← dist_eq_norm]
    exact le_of_not_gt (ho i z hz)
  have hu (i) (z) (hz : z ∈ ball x R) : ‖g i z‖ ≤ r⁻¹ := by
    unfold g
    rw [norm_inv]
    exact inv_anti₀ hr (hl i z hz)
  have hx' := mem_ball_self (x := x) hR
  have hsmall : ∀ᶠ z in 𝓝 x, (r⁻¹ + r⁻¹) / R * dist z x < B⁻¹ / 2 := by
    have hc : Continuous (fun z : ℂ ↦ (r⁻¹ + r⁻¹) / R * dist z x) := by fun_prop
    exact hc.continuousAt.eventually (gt_mem_nhds (by
      simp only [dist_self, mul_zero]
      positivity))
  refine ⟨(B⁻¹ / 2)⁻¹ + ‖a‖, ?_⟩
  filter_upwards [ball_mem_nhds x hR, hsmall] with z hz hs i
  have hg : DifferentiableOn ℂ (g i) (ball x R) :=
    ((hd i).sub_const a).inv fun w hw ↦ norm_pos_iff.mp (hr.trans_le (hl i w hw))
  have hm : MapsTo (g i) (ball x R) (closedBall (g i x) (r⁻¹ + r⁻¹)) := by
    intro w hw
    rw [mem_closedBall, dist_eq_norm]
    exact (norm_sub_le _ _).trans (add_le_add (hu i w hw) (hu i x hx'))
  have h₁ := (Complex.dist_le_div_mul_dist_of_mapsTo_ball hg hm hz).trans_lt hs
  have h₂ : B⁻¹ ≤ ‖g i x‖ := by
    change B⁻¹ ≤ ‖(F i x - a)⁻¹‖
    rw [norm_inv]
    exact inv_anti₀ (hr.trans_le (hl i x hx')) ((norm_sub_le _ _).trans
      ((add_le_add_left (hC i) _).trans (le_max_right _ _)))
  have h₃ : B⁻¹ / 2 ≤ ‖g i z‖ := by
    rw [dist_comm, dist_eq_norm] at h₁
    linarith only [h₁, h₂, norm_sub_norm_le (g i x) (g i z)]
  have h₄ := inv_anti₀ (by positivity : 0 < B⁻¹ / 2) h₃
  simp only [g, norm_inv, inv_inv] at h₄
  calc ‖F i z‖ = ‖F i z - a + a‖ := by rw [sub_add_cancel]
    _ ≤ _ := (norm_add_le _ _).trans (add_le_add_left h₄ _)

/-- The inverse images of every nonempty open set accumulate on the
frontier of a closed boundedness locus. -/
theorem frontier_subset_closure_preimages_boundedLocus
    (hd : ∀ i, Differentiable ℂ (F i)) (hk : IsClosed (boundedLocus F))
    {U : Set ℂ} (hu : IsOpen U) (hn : U.Nonempty) :
    frontier (boundedLocus F) ⊆ closure (⋃ i, F i ⁻¹' U) := by
  obtain ⟨a, ha⟩ := hn
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp (hu.mem_nhds ha)
  intro x hx
  by_contra hc
  obtain ⟨R, hR, h⟩ := Metric.mem_nhds_iff.mp (isClosed_closure.isOpen_compl.mem_nhds hc)
  have ho : ∀ i, ∀ z ∈ ball x R, F i z ∉ ball a r :=
    fun i _ hz hi ↦ h hz (subset_closure (mem_iUnion.mpr ⟨i, hsub hi⟩))
  obtain ⟨M, hm⟩ := eventually_bounded_of_omits_ball hr hR
    (fun i ↦ (hd i).differentiableOn) ho (hk.frontier_subset hx)
  apply hx.2
  exact mem_interior_iff_mem_nhds.mpr (hm.mono fun _ hz ↦ mem_boundedLocus_iff.mpr ⟨M, hz⟩)

/-- In particular every nonempty open set has backward images approaching
the entire boundary of a closed bounded-orbit locus. -/
theorem frontier_subset_closure_backwardSaturation_of_open {f : ℂ → ℂ} {U : Set ℂ}
    (hd : Differentiable ℂ f) (hk : IsClosed (boundedOrbitSet f))
    (hu : IsOpen U) (hn : U.Nonempty) :
    frontier (boundedOrbitSet f) ⊆ closure (backwardSaturation f U) :=
  frontier_subset_closure_preimages_boundedLocus (F := fun n : ℕ ↦ f^[n]) hd.iterate hk hu hn

/-- A closed bounded-orbit locus with nonempty interior is regular
closed. This applies to any entire map. -/
theorem closure_interior_boundedOrbitSet {f : ℂ → ℂ} (hd : Differentiable ℂ f)
    (hk : IsClosed (boundedOrbitSet f)) (hn : (interior (boundedOrbitSet f)).Nonempty) :
    closure (interior (boundedOrbitSet f)) = boundedOrbitSet f := by
  have hsub : backwardSaturation f (interior (boundedOrbitSet f)) ⊆
      interior (boundedOrbitSet f) :=
    interior_maximal (backwardSaturation_subset_boundedOrbitSet interior_subset)
      (isOpen_backwardSaturation hd.continuous isOpen_interior)
  have h := frontier_subset_closure_backwardSaturation_of_open hd hk isOpen_interior hn
  refine Subset.antisymm (closure_minimal interior_subset hk) fun x hx ↦ ?_
  by_cases hi : x ∈ interior (boundedOrbitSet f)
  · exact subset_closure hi
  exact closure_mono hsub (h ⟨subset_closure hx, hi⟩)

end TopologyByExample
