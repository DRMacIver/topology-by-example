/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLanding
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCuspExpansion
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticQuarter
import TopologyByExample.Theorems.PlaneTopology.ExteriorShortExpansion
import Mathlib.Tactic.NormNum

/-!
# Local connectivity throughout the closed quarter disc

For the cusp parameter the quadratic strictly increases short
distances on each compact part of the closed exterior. This
allows the landing argument to reach the parabolic fixed point.
Elsewhere in the closed disc the third iterate expands on the
Julia set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {c : ℂ}

/-- Strict expansion at short distances on compact parts of a closed
set containing the exterior suffices for local connectedness of a
connected filled Julia set. -/
theorem locallyConnectedSpace_filledJuliaSet_of_short_expansion (hc : c ∈ mandelbrotSet)
    {L : Set ℂ} (hl : IsClosed L) (hs : (filledJuliaSet c)ᶜ ⊆ L)
    (he : ∀ K, IsCompact K → K ⊆ L → ∃ r > 0, ExpandsShortDistances (quadraticMap c) K r) :
    LocallyConnectedSpace (filledJuliaSet c) := by
  have hk := (isCompact_sublevel_quadraticPotential c 1).inter_right hl
  have hb := bijOn_quadraticExteriorMap hc
  refine locallyConnectedSpace_of_exterior_short_expansion (isCompact_filledJuliaSet c)
    (differentiableOn_quadraticExteriorMap hc) hb (tendsto_quadraticExteriorMap c)
    (continuous_quadraticMap c) (d := 2) one_lt_two (fun w hw ↦ ?_) hk one_pos
    (fun w hw hr ↦ ⟨?_, hs (hb.mapsTo hw)⟩) (he _ hk inter_subset_right)
  · simpa using iterate_quadraticExteriorMap hc hw 1
  · exact (quadraticPotential_exteriorMap hc hw).trans_le hr

namespace QuadraticCusp

/-- The cusp belongs to the connectedness locus. -/
theorem mem_mandelbrotSet : (1 / 4 : ℂ) ∈ mandelbrotSet :=
  closedBall_quarter_subset_mandelbrotSet
    (mem_closedBall_zero_iff.mpr (by norm_num [norm_div]))

/-- The three non-strict inequalities define a closed set. -/
theorem isClosed_outer : IsClosed outer := by
  have hf : Continuous f := continuous_quadraticMap _
  exact (isClosed_le continuous_const continuous_norm).inter
    ((isClosed_le continuous_const hf.norm).inter (isClosed_le continuous_const (hf.comp hf).norm))

/-- An escaping orbit never enters the closed half disc. -/
theorem compl_subset_outer : (filledJuliaSet (1 / 4))ᶜ ⊆ outer := by
  have h₀ (z : ℂ) (hz : z ∉ filledJuliaSet (1 / 4)) : 1 / 2 ≤ ‖z‖ := by
    apply le_of_not_gt
    exact fun h ↦ hz (closedBall_half_subset_filledJuliaSet
      (by norm_num [norm_div]) (mem_closedBall_zero_iff.mpr h.le))
  intro z hz
  have h₁ : f z ∉ filledJuliaSet (1 / 4) := mt quadraticMap_mem_filledJuliaSet_iff.mp hz
  exact ⟨h₀ z hz, h₀ _ h₁, h₀ _ (mt quadraticMap_mem_filledJuliaSet_iff.mp h₁)⟩

end QuadraticCusp

/-- Local connectivity of the filled cauliflower. -/
theorem locallyConnectedSpace_filledJuliaSet_quarter :
    LocallyConnectedSpace (filledJuliaSet (1 / 4)) :=
  locallyConnectedSpace_filledJuliaSet_of_short_expansion QuadraticCusp.mem_mandelbrotSet
    QuadraticCusp.isClosed_outer QuadraticCusp.compl_subset_outer
    (fun _ ↦ QuadraticCusp.exists_expandsShortDistances)

/-- Local connectivity of the parabolic Julia set at the cusp. -/
theorem locallyConnectedSpace_juliaSet_quarter : LocallyConnectedSpace (juliaSet (1 / 4)) :=
  (locallyConnectedSpace_filledJuliaSet_iff QuadraticCusp.mem_mandelbrotSet).mp
    locallyConnectedSpace_filledJuliaSet_quarter

/-- Every parameter in the closed quarter disc has locally connected
filled Julia set, including the parabolic parameter on its boundary. -/
theorem locallyConnectedSpace_filledJuliaSet_of_norm_le_quarter (hc : ‖c‖ ≤ 1 / 4) :
    LocallyConnectedSpace (filledJuliaSet c) := by
  rcases eq_or_ne c (1 / 4) with rfl | h
  · exact locallyConnectedSpace_filledJuliaSet_quarter
  exact (isExpandingQuadratic_of_norm_le_quarter hc h).locallyConnectedSpace_filledJuliaSet
    (closedBall_quarter_subset_mandelbrotSet (mem_closedBall_zero_iff.mpr hc))

/-- Every parameter in the closed quarter disc has locally connected Julia set. -/
theorem locallyConnectedSpace_juliaSet_of_norm_le_quarter (hc : ‖c‖ ≤ 1 / 4) :
    LocallyConnectedSpace (juliaSet c) :=
  (locallyConnectedSpace_filledJuliaSet_iff
    (closedBall_quarter_subset_mandelbrotSet (mem_closedBall_zero_iff.mpr hc))).mp
    (locallyConnectedSpace_filledJuliaSet_of_norm_le_quarter hc)

end TopologyByExample
