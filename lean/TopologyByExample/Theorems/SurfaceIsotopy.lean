/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceDifferentiable
public import TopologyByExample.Theorems.CWManifoldIsotopy
public import TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point-free isotopies on closed topological surfaces

The constructed real C² atlas permits the small isotopy argument.
A closed connected topological surface with a CW structure admits
such motions precisely when its Euler characteristic is zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open TopologicalSpace CWComplexes
open scoped Manifold unitInterval

private theorem model {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : ∀ x : X, LocalModels.At x (Fin 2 → ℝ)) :
    ∃ _ : ChartedSpace ℂ X, IsManifold 𝓘(ℝ, ℂ) 2 X := by
  let L : (Fin 2 → ℝ) ≃L[ℝ] ℂ := ContinuousLinearEquiv.ofFinrankEq (by
    simp [Complex.finrank_real_complex])
  exact differentiable_surface fun x ↦ (h x).change L.toHomeomorph

end TopologyByExample.FixedPointIndex.Surface

open TopologicalSpace

namespace TopologyByExample.FixedPointIndex

open CWComplexes
open scoped unitInterval

/-- A closed connected topological surface with a CW structure and
Euler characteristic zero admits uniformly small isotopies moving
every point at every positive time. -/
theorem small_isotopy_of_surface {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [CWComplexSpace X] (h : ∀ x : X, LocalModels.At x (Fin 2 → ℝ))
    (hχ : EulerCharacteristicZeroSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, t ≠ 0 → ∀ x, H.map t x ≠ x := by
  obtain ⟨_, _⟩ := Surface.model h
  exact small_isotopy_of_isManifold ℂ hχ hε

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X] [CWComplexSpace X]
  (h : ∀ x : X, LocalModels.At x (Fin 2 → ℝ))

include h

/-- Vanishing Euler characteristic characterizes positive-time
fixed-point-free isotopies on closed connected topological surfaces
with a CW structure. -/
theorem positive_isotopy_iff_eulerCharacteristicZero_of_two :
    (∃ F : Isotopy X, ∀ t : I, t ≠ 0 → ∀ x, F.map t x ≠ x) ↔
      EulerCharacteristicZeroSpace X := by
  have : MetrizableSpace X := cw_compact_metrizable
  let := metrizableSpaceMetric X
  obtain ⟨_, _⟩ := Surface.model h
  exact isotopy_iff_eulerCharacteristicZero ℂ

/-- The identity is isotopic to a fixed-point-free homeomorphism
precisely when the Euler characteristic is zero. -/
theorem isotopy_iff_eulerCharacteristicZero_of_two :
    (∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x) ↔ EulerCharacteristicZeroSpace X := by
  constructor
  · rintro ⟨H, hH⟩
    exact eulerCharacteristicZero_of_motion _ H.homotopic hH
  intro hχ
  obtain ⟨H, hH⟩ := (positive_isotopy_iff_eulerCharacteristicZero_of_two h).mpr hχ
  exact ⟨H, hH 1 one_ne_zero⟩

/-- Euler characteristic zero gives a fixed-point-free homeomorphism
of a closed connected topological surface with a CW structure. -/
theorem not_homeomorphismFixedPointProperty_of_two (hχ : EulerCharacteristicZeroSpace X) :
    ¬ HomeomorphismFixedPointProperty X := by
  obtain ⟨H, hH⟩ := (isotopy_iff_eulerCharacteristicZero_of_two h).mpr hχ
  intro hf
  obtain ⟨x, hx⟩ := hf.out (H.map 1)
  exact hH x hx

assert_standard_axioms small_isotopy_of_surface
assert_standard_axioms positive_isotopy_iff_eulerCharacteristicZero_of_two
assert_standard_axioms isotopy_iff_eulerCharacteristicZero_of_two
assert_standard_axioms not_homeomorphismFixedPointProperty_of_two

end TopologyByExample.FixedPointIndex
