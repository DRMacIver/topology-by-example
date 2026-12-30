/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Density
public import TopologyByExample.Theorems.PlanarLipschitz.Discs
import Mathlib.Tactic.Linarith

/-!
# A collar area estimate in terms of frontier length

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {F : Finset ℂ} {p q : ℂ} {δ : ℝ}

/-- The size of a separated set is controlled by a common lower bound
on the Hausdorff length in balls about its points. -/
theorem count_of_density (hK : MeasurableSet K) (hl : μH[1] K ≠ ∞)
    (hs : (↑F : Set ℂ).Pairwise (fun x y ↦ 2 * δ ≤ dist x y))
    (hd : ∀ x ∈ F, ENNReal.ofReal δ ≤ μH[1] (K ∩ ball x δ)) :
    F.card * δ ≤ (μH[1] : Measure ℂ).real K := by
  let V (x : ℂ) := K ∩ ball x δ
  have hv (x) : V x ⊆ K := inter_subset_left
  have hfin (x) : μH[1] (V x) ≠ ∞ := measure_ne_top_of_subset (hv x) hl
  have hpair : (↑F : Set ℂ).PairwiseDisjoint V := by
    intro x hx y hy hne
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    linarith [hs hx hy hne, mem_ball.mp hz.2, mem_ball.mp hz'.2, dist_triangle_left x y z]
  let μ : Measure ℂ := μH[1]
  calc
    F.card * δ = ∑ _x ∈ F, δ := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ ∑ x ∈ F, μ.real (V x) := Finset.sum_le_sum fun x hx ↦
      (ENNReal.ofReal_le_iff_le_toReal (hfin x)).mp (hd x hx)
    _ = μ.real (⋃ x ∈ F, V x) := (measureReal_biUnion_finset hpair
      (fun _ _ ↦ hK.inter measurableSet_ball) (fun x _ ↦ hfin x)).symm
    _ ≤ μ.real K := measureReal_mono (iUnion₂_subset fun x _ ↦ hv x) hl

private theorem cover_collar (hδ : 0 < δ)
    (h : frontier K ⊆ ⋃ x ∈ F, ball x (2 * δ)) :
    thickening δ K \ K ⊆ ⋃ x ∈ F, ball x (3 * δ) := by
  rintro z ⟨hz, hz'⟩
  obtain ⟨x, hx, hx'⟩ := mem_thickening_iff.mp hz
  have hx'' : x ∈ ball z δ := mem_ball.mpr (by rwa [dist_comm])
  obtain ⟨w, hw, hw'⟩ := touches_frontier isPreconnected_ball hx'' hx
    (mem_ball_self hδ) (fun h ↦ hz' (interior_subset h))
  obtain ⟨u, hu, hu'⟩ := mem_iUnion₂.mp (h hw')
  exact mem_iUnion₂.mpr ⟨u, hu, mem_ball.mpr (by
    linarith [mem_ball.mp hw, mem_ball.mp hu', dist_triangle_left z u w])⟩

/-- For a nonseparating plane continuum of finite frontier length, the
area of every collar up to half a witnessed diameter is at most a
constant times its width and the frontier length. -/
theorem area_of_frontier_length (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hp : p ∈ K) (hq : q ∈ K) (hδ : 0 < δ)
    (hd : 2 * δ ≤ dist p q) (hl : μH[1] (frontier K) ≠ ∞) :
    volume.real (thickening δ K \ K) ≤
      9 * Real.pi * (μH[1] : Measure ℂ).real (frontier K) * δ := by
  obtain ⟨C⟩ := carrier hk hc ho
  have hfK := hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset
  obtain ⟨F, hf, hs, hcov⟩ := maximal_packing hδ hfK (Subset.refl _)
  have hfin : volume (⋃ x ∈ F, ball x (3 * δ)) ≠ ∞ :=
    measure_biUnion_ne_top F.finite_toSet (fun _ _ ↦ measure_ball_ne_top)
  refine (measureReal_mono (cover_collar hδ hcov) hfin).trans ?_
  refine (measureReal_biUnion_finset_le (μ := volume) F (fun x ↦ ball x (3 * δ))).trans ?_
  simp only [disc_area _ (show 0 < 3 * δ by linarith), Finset.sum_const, nsmul_eq_mul]
  have h := count_of_density isClosed_frontier.measurableSet hl hs
    (fun _ hx ↦ C.frontier_density (hf hx) hp hq hd)
  linarith [mul_le_mul_of_nonneg_left h (mul_pos Real.pi_pos hδ).le]

end TopologyByExample.PlanarLipschitz
