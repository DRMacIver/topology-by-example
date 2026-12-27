/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticNeutral
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters
public import TopologyByExample.Theorems.ResidualCircle
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Residual sets of Cremer parameters

Suppose a continuous family, indexed by the unit circle, has periodic
points with prescribed multiplier equal to the parameter on the circle.
At roots of unity every such point lies on the Julia set. This condition
holds on a dense Gδ by compactness of the graph of marked periodic
points. Removing the countably many roots leaves a residual set of
Cremer parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Set Topology

namespace TopologyByExample

variable {p : ℕ}

/-- Along a continuous choice of quadratic parameters with prescribed
unit multiplier for the return map, the parameters with a Cremer cycle
are residual. The periodic point need not vary continuously. -/
theorem eventually_quadraticCremerSet_of_multiplier (hp : 0 < p)
    {c : sphere (0 : ℂ) 1 → ℂ} (hc : Continuous c)
    (hex : ∀ μ, ∃ z, IsPeriodicPt (quadraticMap (c μ)) p z ∧
      deriv ((quadraticMap (c μ))^[p]) z = μ.val) :
    ∀ᶠ μ in residual ↥(sphere (0 : ℂ) 1), c μ ∈ quadraticCremerSet := by
  have : CompactSpace (sphere (0 : ℂ) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  have hg := isGδ_setOf_quadraticPeriodic_mem_juliaSet hp hc
    (μ := fun z : sphere (0 : ℂ) 1 ↦ z.val) continuous_subtypeVal
  have hres : ∀ᶠ μ in residual ↥(sphere (0 : ℂ) 1), ∀ z,
      (μ, z) ∈ quadraticPeriodicGraph p c Subtype.val → z ∈ juliaSet (c μ) := by
    refine residual_of_dense_Gδ hg (dense_isOfFinOrder_sphere.mono ?_)
    intro μ hm z hz
    exact mem_juliaSet_of_isOfFinOrder_deriv hp hz.1 (by rw [hz.2]; exact hm)
  filter_upwards [hres, eventually_not_isOfFinOrder_sphere] with μ h hμ
  obtain ⟨z, hz, hd⟩ := hex μ
  refine ⟨p, hp, z, h z ⟨hz, hd⟩, hz, ?_⟩
  rw [hd]
  exact ⟨mem_sphere_zero_iff_norm.mp μ.property, hμ⟩

/-- The same result expressed intrinsically on a Jordan curve of
parameters parametrised by the multiplier. -/
theorem residual_quadraticCremerSet_of_homeomorph (hp : 0 < p)
    {S : Set ℂ} (e : sphere (0 : ℂ) 1 ≃ₜ S)
    (hex : ∀ μ, ∃ z, IsPeriodicPt (quadraticMap (e μ)) p z ∧
      deriv ((quadraticMap (e μ))^[p]) z = μ.val) :
    {c : S | c.val ∈ quadraticCremerSet} ∈ residual S := by
  rw [← e.residual_map_eq]
  exact eventually_quadraticCremerSet_of_multiplier hp
    (continuous_subtypeVal.comp e.continuous) hex

end TopologyByExample
