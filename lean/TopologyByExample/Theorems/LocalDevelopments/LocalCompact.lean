/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalDevelopments.LocalGDelta
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.FactorTransfers

/-!
# Regular neighbourhoods in hereditarily Lindelöf spaces

A regular neighbourhood in a hereditarily Lindelöf space is perfectly
normal. Submetacompactness allows the local conclusions about closed sets
to be combined without requiring separation of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X : Type*} [TopologicalSpace X] [SubmetacompactSpace X]
    [HereditarilyLindelofSpace X]

theorem local_regular (hl : ∀ x : X, ∃ U ∈ 𝓝 x, RegularSpace U) : GDeltaSpace X := by
  apply gdelta_space
  intro x
  obtain ⟨U, hu, hr⟩ := hl x
  have : HereditarilyLindelofSpace U := Factors.hereditarilyLindelof IsEmbedding.subtypeVal
  have : PerfectlyNormalSpace U :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  exact ⟨U, hu, GDeltaSpace.of_perfectlyNormal⟩

theorem compact_gdelta [LocallyHausdorffSpace X] [LocallyCompactSpace X] : GDeltaSpace X := by
  apply local_regular
  intro x
  obtain ⟨U, hu, hh⟩ := LocallyHausdorffSpace.out x
  obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds x U hu
  have : T2Space K := (IsEmbedding.inclusion hs).t2Space
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  exact ⟨K, hk, inferInstance⟩

end TopologyByExample.HalfLineBridges
