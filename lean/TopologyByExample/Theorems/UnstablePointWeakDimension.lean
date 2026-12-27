/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointDimension
public import TopologyByExample.Theorems.CompatibleProper
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Instantaneous avoidance in weakly infinite dimension

The partition property of weakly infinite-dimensional spaces gives
compatible indices under paracompactness. Their pullback under proper
maps allows arbitrary compact factors in the source of a deformation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

variable {X Y Z : Type*} [MetricSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [WeaklyInfiniteDimensionalSpace Z] {a : X}

/-- A map from a space admitting a proper map to a paracompact weakly
infinite-dimensional space can be deformed instantly off a homotopically
unstable point, keeping every value outside a prescribed neighbourhood fixed. -/
theorem SmallPushes.instantOn_of_proper_weaklyInfiniteDimensional [ParacompactSpace Z]
    (h : SmallPushes a) {p : Y → Z} (hp : IsProperMap p)
    {f : Y → X} (hf : Continuous f)
    {U : Set X} (hu : U ∈ 𝓝 a) :
    ∃ G : Y × I → X, Continuous G ∧ (∀ y, G (y, 0) = f y) ∧
      (∀ y, f y ∉ U → ∀ t, G (y, t) = f y) ∧ ∀ y (t : I), 0 < (t : ℝ) → G (y, t) ≠ a :=
  h.instantOn_of_compatible_indices
    (WeaklyInfiniteDimensionalSpace.hasCompatibleIndices.of_proper hp) hf hu

/-- A neighbourhood admitting a proper map to any weakly infinite-dimensional
space suffices for the instantaneous deformation criterion. -/
theorem smallPushes_iff_instantPush_of_proper_weaklyInfiniteDimensional
    {K : Set X} (hk : K ∈ 𝓝 a) {p : K → Z} (hp : IsProperMap p) :
    SmallPushes a ↔ InstantPush a :=
  smallPushes_iff_instantPush_of_compatible_indices hk
    (.of_proper_weaklyInfiniteDimensional hp)

/-- On a weakly infinite-dimensional neighbourhood, arbitrarily small
deformations missing a point at the end give a deformation missing it
at every positive time. -/
theorem smallPushes_iff_instantPush_of_weaklyInfiniteDimensional
    {K : Set X} (hk : K ∈ 𝓝 a) [WeaklyInfiniteDimensionalSpace K] :
    SmallPushes a ↔ InstantPush a :=
  smallPushes_iff_instantPush_of_proper_weaklyInfiniteDimensional hk isProperMap_id

end TopologyByExample.UnstablePoint
