/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWManifoldMotion
public import TopologyByExample.Theorems.FixedPointDifferentiable
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Analysis.Normed.Module.FiniteDimension
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Fixed-point-free isotopies of compact differentiable manifolds

The identity on a closed connected real C¹ manifold with a CW structure
admits an isotopy moving every point at every positive time precisely
when the Euler characteristic vanishes. In a compatible metric one
can require the entire isotopy to be uniformly small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.FixedPointIndex

open CWComplexes
open scoped Manifold unitInterval

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

private theorem manifold_of_charts (X : Type*) [MetricSpace X] [CompactSpace X]
    [ChartedSpace E X] : LocalModels.Manifold false X := by
  let e := (Module.finBasis ℝ E).equivFun.toContinuousLinearEquiv.toHomeomorph
  refine ⟨⟨Module.finrank ℝ E, fun x ↦ ?_⟩, inferInstance, inferInstance⟩
  exact LocalModels.At.change ⟨chartAt E x, mem_chart_source E x⟩ e

/-- A closed connected C¹ manifold with a CW structure and Euler characteristic
zero admits uniformly small isotopies moving every point at all positive times. -/
theorem small_isotopy_of_isManifold {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [CWComplexSpace X] [ChartedSpace E X] [IsManifold 𝓘(ℝ, E) 1 X]
    (hχ : EulerCharacteristicZeroSpace X) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, t ≠ 0 → ∀ x, H.map t x ≠ x := by
  refine (strictAtlas_of_isManifold E X).isotopy (fun δ hδ ↦ ?_) hε
  obtain ⟨f, -, hd, hf⟩ := small_motion (manifold_of_charts E X) hχ hδ
  exact ⟨f, f.continuous, fun x ↦ ⟨hf x, hd x⟩⟩

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X]
  [CWComplexSpace X] [ChartedSpace E X] [IsManifold 𝓘(ℝ, E) 1 X]

include E in
/-- The Euler characteristic is the exact obstruction to an isotopy of the
identity which is fixed-point-free at all positive times. -/
theorem isotopy_iff_eulerCharacteristicZero :
    (∃ H : Isotopy X, ∀ t : I, t ≠ 0 → ∀ x, H.map t x ≠ x) ↔
      EulerCharacteristicZeroSpace X := by
  constructor
  · rintro ⟨H, hH⟩
    exact eulerCharacteristicZero_of_motion _ H.homotopic (hH 1 one_ne_zero)
  intro hχ
  have : MetrizableSpace X := cw_compact_metrizable
  let : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨H, -, hf⟩ := small_isotopy_of_isManifold E hχ zero_lt_one
  exact ⟨H, hf⟩

include E in
/-- A closed connected C¹ manifold with a CW structure and vanishing Euler
characteristic admits a fixed-point-free homeomorphism. -/
theorem not_homeomorphismFixedPointProperty_of_isManifold (hχ : EulerCharacteristicZeroSpace X) :
    ¬ HomeomorphismFixedPointProperty X := by
  obtain ⟨H, hH⟩ := (isotopy_iff_eulerCharacteristicZero E).mpr hχ
  intro h
  obtain ⟨x, hx⟩ := h.out (H.map 1)
  exact hH 1 one_ne_zero x hx

assert_standard_axioms small_isotopy_of_isManifold
assert_standard_axioms isotopy_iff_eulerCharacteristicZero
assert_standard_axioms not_homeomorphismFixedPointProperty_of_isManifold

end TopologyByExample.FixedPointIndex
