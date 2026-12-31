/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.FrontierArea
import Mathlib.Topology.Connected.HausdorffMeasure
import Mathlib.Tactic.Linarith

/-!
# Area bounds from finite unions of approximating continua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K S : Set ℂ} {δ : ℝ} {ι : Type*}

/-- The area of a thickening is controlled by the length of a compact
connected set, with a separate bound for a set small at this scale. -/
theorem area_of_preconnected (hs : IsCompact S) (hc : IsPreconnected S)
    (hl : μH[1] S ≠ ∞) (hδ : 0 < δ) :
    volume.real (thickening (2 * δ) S) ≤
      16 * Real.pi * δ * max δ ((μH[1] : Measure ℂ).real S) := by
  obtain ⟨F, hf, hsep, hcov⟩ := maximal_packing hδ hs (Subset.refl _)
  have hcount : F.card * δ ≤ max δ ((μH[1] : Measure ℂ).real S) := by
    by_cases h : 1 < F.card
    · refine le_max_of_le_right (count_of_density hs.measurableSet hl hsep ?_)
      intro x hx
      obtain ⟨y, hy, hy'⟩ := Finset.exists_mem_ne h x
      have hd : ENNReal.ofReal δ ≤ edist x y := by
        rw [edist_dist]
        exact ENNReal.ofReal_le_ofReal (by linarith [hsep hx hy hy'.symm])
      rw [← eball_ofReal]
      exact hc.le_hausdorffMeasure_of_le_edist (hf hx) (hf hy) hd
    have h' : (F.card : ℝ) ≤ 1 := by exact_mod_cast le_of_not_gt h
    exact le_max_of_le_left (mul_le_of_le_one_left hδ.le h')
  have hcover : thickening (2 * δ) S ⊆ ⋃ x ∈ F, ball x (4 * δ) := by
    intro z hz
    obtain ⟨w, hw, hw'⟩ := mem_thickening_iff.mp hz
    obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.mp (hcov hw)
    exact mem_iUnion₂.mpr ⟨x, hx, mem_ball.mpr (by
      linarith [mem_ball.mp hx', dist_triangle z w x])⟩
  have hfin : volume (⋃ x ∈ F, ball x (4 * δ)) ≠ ∞ :=
    measure_biUnion_ne_top F.finite_toSet (fun _ _ ↦ measure_ball_ne_top)
  refine (measureReal_mono hcover hfin).trans ?_
  refine (measureReal_biUnion_finset_le (μ := volume) F (fun x ↦ ball x (4 * δ))).trans ?_
  simp only [disc_area _ (show 0 < 4 * δ by linarith), Finset.sum_const, nsmul_eq_mul]
  linarith [mul_le_mul_of_nonneg_left hcount (mul_pos Real.pi_pos hδ).le]

/-- Approximating the frontier from one side is enough. The approximating
continua may overlap or be disjoint, and points are allowed. -/
theorem area_of_approximation (F : Finset ι) (A : ι → Set ℂ) (hδ : 0 < δ)
    (ha : ∀ i ∈ F, IsCompact (A i) ∧ IsPreconnected (A i) ∧ μH[1] (A i) ≠ ∞)
    (h : frontier K ⊆ ⋃ i ∈ F, thickening δ (A i)) :
    volume.real (thickening δ K \ K) ≤
      16 * Real.pi * δ * ∑ i ∈ F, max δ ((μH[1] : Measure ℂ).real (A i)) := by
  have hcov : thickening δ K \ K ⊆ ⋃ i ∈ F, thickening (2 * δ) (A i) := by
    rintro z ⟨hz, hz'⟩
    obtain ⟨x, hx, hx'⟩ := mem_thickening_iff.mp hz
    have hx'' : x ∈ ball z δ := mem_ball.mpr (by rwa [dist_comm])
    obtain ⟨w, hw, hw'⟩ := touches_frontier isPreconnected_ball hx'' hx
      (mem_ball_self hδ) (fun h ↦ hz' (interior_subset h))
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (h hw')
    obtain ⟨y, hy, hy'⟩ := mem_thickening_iff.mp hi'
    exact mem_iUnion₂.mpr ⟨i, hi, mem_thickening_iff.mpr ⟨y, hy, by
      linarith [mem_ball.mp hw, dist_triangle_left z y w]⟩⟩
  have hfin : volume (⋃ i ∈ F, thickening (2 * δ) (A i)) ≠ ∞ :=
    measure_biUnion_ne_top F.finite_toSet
      (fun i hi ↦ (ha i hi).1.isBounded.thickening.measure_lt_top.ne)
  refine (measureReal_mono hcov hfin).trans ?_
  refine (measureReal_biUnion_finset_le (μ := volume) F
    (fun i ↦ thickening (2 * δ) (A i))).trans ?_
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi ↦
    area_of_preconnected (ha i hi).1 (ha i hi).2.1 (ha i hi).2.2 hδ

end TopologyByExample.PlanarLipschitz
