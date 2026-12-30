/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
public import TopologyByExample.Theorems.PlanarLipschitz.ConnectedCriterion
public import TopologyByExample.Theorems.PlanarLipschitz.Symmetry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Fixed points of metric self-maps and the quadratic connectedness locus

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {c : ℂ} {E : ℝ → ℝ}

private theorem negative_filled (z : ℂ) (hz : z ∈ filledJuliaSet c) :
    -z ∈ filledJuliaSet c :=
  neg_mem_filledJuliaSet_iff.mpr hz

private theorem negative_julia (z : ℂ) (hz : z ∈ juliaSet c) : -z ∈ juliaSet c := by
  have he : (Homeomorph.neg ℂ) ⁻¹' filledJuliaSet c = filledJuliaSet c :=
    Set.ext fun _ ↦ neg_mem_filledJuliaSet_iff
  change z ∈ (Homeomorph.neg ℂ) ⁻¹' frontier (filledJuliaSet c)
  rw [(Homeomorph.neg ℂ).preimage_frontier, he]
  exact hz

/-- The Mandelbrot set is exactly the locus where all isometric
self-embeddings of the filled Julia set have a fixed point. -/
theorem filled_isometry_iff :
    (∀ f : filledJuliaSet c → filledJuliaSet c, Isometry f → ∃ x, f x = x) ↔
      c ∈ mandelbrotSet :=
  isometry_fixed_iff (isCompact_filledJuliaSet c).isBounded negative_filled

/-- On a Julia set isometries detect whether the critical point
belongs to the boundary. -/
theorem julia_isometry_iff :
    (∀ f : juliaSet c → juliaSet c, Isometry f → ∃ x, f x = x) ↔ 0 ∈ juliaSet c :=
  isometry_fixed_iff (isCompact_juliaSet c).isBounded negative_julia

/-- Much more than isometries can be tested without changing the
connectedness locus. -/
theorem filled_small_error_iff (hE : MonotoneOn E (Ioc 0 1))
    (hp : ∀ t ∈ Ioc 0 1, 0 < E t) (hd : ¬IntegrableOn (fun t ↦ t / E t) (Ioc 0 1)) :
    SmallErrorFixed (filledJuliaSet c) E ↔ c ∈ mandelbrotSet := by
  refine ⟨fun h ↦ filled_isometry_iff.mp (fun _ ↦ h.isometry hp), fun hc ↦ ?_⟩
  exact (small_error_iff_connected (isCompact_filledJuliaSet c)
    (isConnected_compl_filledJuliaSet c) hE hp hd).mpr (isConnected_filledJuliaSet_of_mem hc)

/-- When the filled Julia set has empty interior the same test works
on the Julia set itself. -/
theorem julia_small_error_iff (hi : interior (filledJuliaSet c) = ∅)
    (hE : MonotoneOn E (Ioc 0 1)) (hp : ∀ t ∈ Ioc 0 1, 0 < E t)
    (hd : ¬IntegrableOn (fun t ↦ t / E t) (Ioc 0 1)) :
    SmallErrorFixed (juliaSet c) E ↔ c ∈ mandelbrotSet := by
  rw [juliaSet, (isCompact_filledJuliaSet c).isClosed.frontier_eq, hi, sdiff_empty]
  exact filled_small_error_iff hE hp hd

/-- The half-turn witnesses failure of the homeomorphism fixed-point
property on every filled Julia set with escaping critical point. -/
theorem filled_no_homeomorphism (hc : c ∉ mandelbrotSet) :
    ¬HomeomorphismFixedPointProperty (filledJuliaSet c) :=
  fun h ↦ hc (centre_of_homeomorphism_fixed negative_filled h)

/-- A critical point off the Julia set gives a fixed-point-free
homeomorphism of that Julia set. -/
theorem julia_no_homeomorphism (hc : 0 ∉ juliaSet c) :
    ¬HomeomorphismFixedPointProperty (juliaSet c) :=
  fun h ↦ hc (centre_of_homeomorphism_fixed negative_julia h)

/-- In particular, the half-turn acts freely in the escaping case. -/
theorem julia_no_homeomorphism_escaping (hc : c ∉ mandelbrotSet) :
    ¬HomeomorphismFixedPointProperty (juliaSet c) :=
  julia_no_homeomorphism fun h ↦ hc ((isCompact_filledJuliaSet c).isClosed.frontier_subset h)

/-- On the closed parameter disc of radius one quarter the critical
point has a whole neighbourhood of bounded orbits. -/
theorem julia_no_homeomorphism_quarter (hc : ‖c‖ ≤ 1 / 4) :
    ¬HomeomorphismFixedPointProperty (juliaSet c) := by
  refine julia_no_homeomorphism fun h ↦ h.2
    (mem_interior_iff_mem_nhds.mpr (mem_of_superset
      (closedBall_mem_nhds (0 : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)) ?_))
  intro z hz
  have hm : MapsTo (quadraticMap c) (closedBall 0 (1 / 2)) (closedBall 0 (1 / 2)) := by
    intro x hx
    rw [mem_closedBall_zero_iff] at hx ⊢
    refine (norm_add_le (x ^ 2) c).trans ?_
    rw [norm_pow]
    nlinarith [norm_nonneg x]
  exact mem_filledJuliaSet_iff.mpr fun n ↦
    (mem_closedBall_zero_iff.mp (hm.iterate n hz)).trans
      (le_max_of_le_left (by norm_num))

end TopologyByExample.PlanarLipschitz
