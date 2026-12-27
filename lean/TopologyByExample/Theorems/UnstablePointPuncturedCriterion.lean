/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompatibleSums
public import TopologyByExample.Theorems.UnstablePointWeakDimension
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Instantaneous avoidance from punctured neighbourhoods

If a punctured neighbourhood admits compatible indices, adding the point
preserves this property. In particular it suffices to have a proper map
to a weakly infinite-dimensional target near each point of the punctured
neighbourhood. The targets can vary with the point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UnstablePoint

variable {X : Type*} [MetricSpace X] {a : X} {S : Set X}

/-- Compatible indices on a punctured neighbourhood suffice for the
instantaneous deformation criterion. -/
theorem smallPushes_iff_instantPush_of_compatible_punctured_nhds
    (hs : insert a S ∈ 𝓝 a) (hc : HasCompatibleIndices S) :
    SmallPushes a ↔ InstantPush a :=
  smallPushes_iff_instantPush_of_compatible_indices hs (hc.insert_point a)

/-- The criterion still holds if the existence of compatible indices
is only assumed locally on the punctured neighbourhood. -/
theorem smallPushes_iff_instantPush_of_locally_compatible_punctured_nhds
    (hs : insert a S ∈ 𝓝 a) (hl : ∀ y : S, ∃ K ∈ 𝓝 y, HasCompatibleIndices ↥K) :
    SmallPushes a ↔ InstantPush a :=
  smallPushes_iff_instantPush_of_compatible_punctured_nhds hs (.of_local hl)

/-- A punctured neighbourhood mapping properly to any weakly
infinite-dimensional space suffices for the criterion. -/
theorem smallPushes_iff_instantPush_of_proper_weaklyInfiniteDimensional_punctured_nhds
    (hs : insert a S ∈ 𝓝 a) {Z : Type*} [TopologicalSpace Z]
    [WeaklyInfiniteDimensionalSpace Z] {p : S → Z} (hp : IsProperMap p) :
    SmallPushes a ↔ InstantPush a :=
  smallPushes_iff_instantPush_of_compatible_punctured_nhds hs
    (.of_proper_weaklyInfiniteDimensional hp)

/-- Each point of the punctured neighbourhood may have its own local
proper map to a weakly infinite-dimensional space. -/
theorem smallPushes_iff_instantPush_of_locally_proper_punctured_nhds
    (hs : insert a S ∈ 𝓝 a) {Z : S → Type*} [∀ y, TopologicalSpace (Z y)]
    [∀ y, WeaklyInfiniteDimensionalSpace (Z y)]
    (hl : ∀ y : S, ∃ K ∈ 𝓝 y, ∃ p : ↥K → Z y, IsProperMap p) :
    SmallPushes a ↔ InstantPush a := by
  apply smallPushes_iff_instantPush_of_locally_compatible_punctured_nhds hs
  intro y
  obtain ⟨K, hk, p, hp⟩ := hl y
  exact ⟨K, hk, .of_proper_weaklyInfiniteDimensional hp⟩

/-- Failure of instantaneous avoidance at an unstable point rules out
every proper map from every punctured neighbourhood to any weakly
infinite-dimensional target. -/
theorem SmallPushes.no_proper_weaklyInfiniteDimensional_punctured_nhds
    (h : SmallPushes a) (ha : ¬InstantPush a) (hs : insert a S ∈ 𝓝 a)
    {Z : Type*} [TopologicalSpace Z] [WeaklyInfiniteDimensionalSpace Z]
    (p : S → Z) : ¬IsProperMap p :=
  fun hp ↦ ha ((smallPushes_iff_instantPush_of_proper_weaklyInfiniteDimensional_punctured_nhds
    hs hp).mp h)

end TopologyByExample.UnstablePoint
