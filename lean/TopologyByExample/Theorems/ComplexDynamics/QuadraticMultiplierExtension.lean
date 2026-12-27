/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCharts
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters
public import TopologyByExample.Theorems.PlaneTopology.JordanConformalExtension
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Extending multiplier coordinates to Jordan boundaries

Inside an attracting component the coordinate is the multiplier of
an exact cycle of period p. On the boundary the same derivative
identity holds for the pth iterate, even if the exact period drops.
The boundary map is a homeomorphism when the component is a Jordan
domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Metric Set TauCeti Topology
open MLC.Quad MLC.SatRoot

namespace TopologyByExample

variable {p : ℕ} [NeZero p] {ψ F : ℂ → ℂ}

/-- The periodic point and multiplier equations hold on the closed
disc for every continuous extension of a multiplier chart. -/
theorem exists_periodic_of_continuousOn_multChart
    (h : MultChart p ψ) (hc : ContinuousOn F (closedBall 0 1))
    (he : EqOn F ψ (ball 0 1)) {μ : ℂ} (hμ : μ ∈ closedBall (0 : ℂ) 1) :
    ∃ z, IsPeriodicPt (quadraticMap (F μ)) p z ∧
      deriv ((quadraticMap (F μ))^[p]) z = μ := by
  let D := closedBall (0 : ℂ) 1
  have : CompactSpace D := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have hF : Continuous (fun x : D ↦ F x) :=
    continuousOn_iff_continuous_domRestrict.mp hc
  have hcl := isClosed_setOf_exists_quadraticPeriodic (NeZero.pos p) hF
    (continuous_subtypeVal (p := fun z ↦ z ∈ D))
  let S : Set D := {x | x.val ∈ ball (0 : ℂ) 1}
  have hsub : ball (0 : ℂ) 1 ⊆ Subtype.val '' S :=
    fun z hz ↦ ⟨⟨z, ball_subset_closedBall hz⟩, hz, rfl⟩
  have hmem : (⟨μ, hμ⟩ : D) ∈ closure S := closure_subtype.mpr
    (closure_mono hsub (by rwa [closure_ball _ one_ne_zero]))
  refine closure_minimal (s := S) ?_ hcl hmem
  intro x hx
  obtain ⟨B, hB⟩ := h.mult x hx
  change ∃ z, IsPeriodicPt (quadraticMap (F x)) p z ∧
    deriv ((quadraticMap (F x))^[p]) z = x.val
  rw [he hx]
  exact ⟨B.b 0, B.iterate_period 0, (isCycle_of_cycle B 0).mult.trans hB⟩

/-- Boundary multiplier coordinates are homeomorphic and give the
return multiplier at an actual periodic point at every boundary parameter. -/
theorem exists_homeomorph_multiplier_of_isJordanCurve {U : Set ℂ}
    (h : MultChart p ψ) (hu : ψ '' ball 0 1 = U) (hj : IsJordanCurve (frontier U)) :
    ∃ e : sphere (0 : ℂ) 1 ≃ₜ frontier U, ∀ μ,
      ∃ z, IsPeriodicPt (quadraticMap (e μ)) p z ∧
        deriv ((quadraticMap (e μ))^[p]) z = μ.val := by
  subst U
  have hb := isCompact_mandelbrotSet.isBounded.subset
    ((image_multChart_subset h).trans (inter_subset_right.trans interior_subset))
  obtain ⟨F, hc, he, hs, -⟩ := exists_continuousOn_closedBall_bijOn_of_isJordanCurve
    (isOpen_image_multChart h) hb hj h.diff h.inj.bijOn_image
  have : CompactSpace (sphere (0 : ℂ) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  have hf : Continuous (hs.mapsTo.restrict _ _ _) :=
    (continuousOn_iff_continuous_domRestrict.mp (hc.mono sphere_subset_closedBall)).subtype_mk _
  let e := Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ hs.bijective) hf
  exact ⟨e, fun μ ↦ exists_periodic_of_continuousOn_multChart h hc he
    (sphere_subset_closedBall μ.property)⟩

end TopologyByExample
