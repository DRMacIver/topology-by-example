/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Packing
public import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Tactic.Linarith

/-!
# A radial packing bound for planar area

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {a δ : ℝ} {E : Set ℝ} {L : Set ℂ} {p : ℂ}

/-- Lebesgue area of an open Euclidean disc. -/
theorem disc_area (v : ℂ) (hδ : 0 < δ) :
    volume.real (ball v δ) = δ ^ 2 * Real.pi := by
  rw [measureReal_def, Complex.volume_ball, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal hδ.le, ENNReal.coe_toReal, NNReal.coe_real_pi]

/-- If every nonexcluded radius supports a disc in the set, the set
has area at least proportional to the product of the interval length
and the disc radius. -/
theorem radial_area (ha : 0 < a) (hδ : 0 < δ)
    (he : volume E ≠ ∞) (hl : volume.real E ≤ a / 2) (hL : volume L ≠ ∞)
    (h : ∀ ρ ∈ Icc (2 * a) (3 * a) \ E, ∃ v ∈ sphere p ρ, ball v δ ⊆ L) :
    Real.pi * a * δ / 8 ≤ volume.real L := by
  obtain ⟨F, hf, hs, hcard⟩ := packing ha hδ he hl
  choose! v hv hb using fun ρ (hρ : ρ ∈ F) ↦ h ρ (hf hρ)
  let U (ρ : ℝ) := ball (v ρ) δ
  have hd : (↑F : Set ℝ).PairwiseDisjoint U := by
    intro x hx y hy hne
    have hdist := dist_dist_dist_le_left (v x) (v y) p
    rw [mem_sphere.mp (hv x hx), mem_sphere.mp (hv y hy)] at hdist
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    linarith [hs hx hy hne, mem_ball.mp hz, mem_ball.mp hz', dist_triangle_left (v x) (v y) z]
  have hu : (⋃ ρ ∈ F, U ρ) ⊆ L := iUnion₂_subset fun ρ hρ ↦ hb ρ hρ
  calc
    Real.pi * a * δ / 8 ≤ (F.card : ℝ) * (δ ^ 2 * Real.pi) := by
      linarith [mul_le_mul_of_nonneg_left hcard (mul_pos Real.pi_pos hδ).le]
    _ = volume.real (⋃ ρ ∈ F, U ρ) := by
      rw [measureReal_biUnion_finset hd (fun _ _ ↦ measurableSet_ball)
        (fun _ _ ↦ measure_ball_ne_top)]
      simp only [U, disc_area _ hδ, Finset.sum_const, nsmul_eq_mul]
    _ ≤ volume.real L := measureReal_mono hu hL

end TopologyByExample.PlanarLipschitz
