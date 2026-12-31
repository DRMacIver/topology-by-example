/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Theorems.SeparableCompressionMaps

/-!
# Continuous injections into separable metrizable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Cardinal Function Set

namespace TopologyByExample.SeparableCompression

/-- The usual real topology is coarser. -/
theorem k : SeparableCompression KTopology :=
  of_injection KTopology.continuous_toReal KTopology.toReal.injective

/-- Each defining sequence converges in the usual topology. -/
theorem rational : SeparableCompression RationalSequence :=
  of_injection RationalSequence.continuous_toReal RationalSequence.toReal.injective

/-- The Euclidean upper half-plane is a compression. -/
theorem niemytzki : SeparableCompression Niemytzki :=
  of_injection Niemytzki.continuous_toPlane Niemytzki.toPlane_injective

/-- Forget box opens in favour of the product topology. -/
theorem box : SeparableCompression BoxRealPower.Space :=
  of_injection BoxRealPower.continuous_toProduct (fun _ _ h ↦ BoxRealPower.Space.ext h)

/-- The usual subspace topology is coarser. -/
theorem wheel : SeparableCompression WheelWithoutHub :=
  of_injection WheelWithoutHub.continuous_val WheelWithoutHub.val_injective

/-- Euclidean distances are bounded above by radial distances. -/
theorem radial : SeparableCompression RadialMetric :=
  of_injection RadialMetric.continuous_symm_toRad RadialMetric.toRad.symm.injective

open PostOfficeMetric in
/-- The Euclidean triangle inequality bounds the distance via the origin. -/
theorem post : SeparableCompression PostOfficeMetric := by
  refine of_injection ?_ toPO.symm.injective
  apply LipschitzWith.continuous (K := 1)
  apply LipschitzWith.of_dist_le_mul
  intro x y
  change dist (toPO.symm x) (toPO.symm y) ≤ _ * podist (toPO.symm x) (toPO.symm y)
  simp only [NNReal.coe_one, one_mul, podist]
  split
  · simp_all
  · rw [dist_eq_norm]
    exact norm_sub_le _ _

open RadialInterval in
/-- The usual inclusion is continuous on each defining line. -/
theorem interval : SeparableCompression RadialInterval := by
  refine of_injection (continuous_of_lineMap ?_) toRI.symm.injective
  intro u _
  change Continuous (fun t : ℝ ↦ (t : ℂ) * u)
  fun_prop

open Ellentuck in
/-- The membership indicators of individual integers form separating coordinates. -/
theorem ellentuck : SeparableCompression Ellentuck := by
  classical
  let f (x : Ellentuck) (n : ℕ) : ℝ := if x ∈ basic {n} univ then 1 else 0
  refine of_injection (f := f) (continuous_pi fun n ↦ ?_) ?_
  · apply continuous_if _ continuous_const.continuousOn continuous_const.continuousOn
    have hc : IsClopen (basic {n} univ) := ⟨isClosed_basic _ _, isOpen_basic _ _⟩
    simp [hc.frontier_eq]
  intro x y h
  apply val_injective
  ext n
  have he := congrFun h n
  by_cases hx : n ∈ x.val <;> by_cases hy : n ∈ y.val <;> simp_all [f, basic]

end TopologyByExample.SeparableCompression
