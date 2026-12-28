/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointRelative
public import TopologyByExample.Theorems.UnstablePointWeakDimension
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Removing unstable points for sources admitting compatible indices

The projection of a cylinder is proper, so compatible choices on its
base suffice for deformations of cylinder maps. This includes punctured
metric spaces admitting a proper map to a weakly infinite-dimensional
space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

variable {X Y Z : Type*} [MetricSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [WeaklyInfiniteDimensionalSpace Z] {a : X}

/-- Compatible indices on the source suffice for instantaneous avoidance
on its cylinder. -/
theorem SmallPushes.cylinder_of_compatible_indices (h : SmallPushes a)
    (hc : HasCompatibleIndices Y) : AvoidsOnCylinder a Y := by
  intro f
  obtain ⟨G, hg, h₀, -, hn⟩ := h.instantOn_of_compatible_indices
    (hc.of_proper isProperMap_fst_of_compactSpace) f.continuous univ_mem
  exact ⟨⟨G, hg⟩, h₀, hn⟩

/-- A compatible puncture at an unstable point of a contractible metric
space is contractible when nonempty. -/
theorem SmallPushes.contractible_of_compatible_compl [ContractibleSpace X] (h : SmallPushes a)
    [Nonempty (Punctured a)] (hc : HasCompatibleIndices (Punctured a)) :
    ContractibleSpace (Punctured a) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ((h.cylinder_of_compatible_indices hc).nullhomotopic (ContinuousMap.id _))

/-- A nonempty puncture of a contractible metric space at an unstable point
is contractible if it maps properly to a weakly infinite-dimensional space. -/
theorem SmallPushes.contractible_of_proper_weaklyInfiniteDimensional_compl
    [ContractibleSpace X] (h : SmallPushes a) [Nonempty (Punctured a)]
    {p : Punctured a → Z} (hp : IsProperMap p) :
    ContractibleSpace (Punctured a) :=
  h.contractible_of_compatible_compl (.of_proper_weaklyInfiniteDimensional hp)

/-- If avoidance cannot be made instantaneous, no neighbourhood maps
properly to a weakly infinite-dimensional space. -/
theorem SmallPushes.no_proper_weaklyInfiniteDimensional_nhds
    (h : SmallPushes a) (ha : ¬InstantPush a) {K : Set X} (hk : K ∈ 𝓝 a)
    (p : K → Z) : ¬IsProperMap p :=
  fun hp ↦ ha ((smallPushes_iff_instantPush_of_proper_weaklyInfiniteDimensional hk hp).mp h)

end TopologyByExample.UnstablePoint
