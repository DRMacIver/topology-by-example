/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionLocal
public import TopologyByExample.Theorems.MonotoneContractionNetwork
import TopologyByExample.Cardinals.StandardQualitative

/-!
# Countably compact ccc domains

The range of a nullhomotopic map is compact and second countable.
If the map is injective, this also describes the domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [MonotonicallyNormalSpace X] [CountablyCompactSpace Y]

/-- Every nullhomotopic map from a countably compact ccc space to a
monotonically normal space has compact second countable range. -/
theorem compact_range {e : C(Y, X)} (hh : e.Nullhomotopic)
    (hy : HasCountableChainCondition Y) :
    IsCompact (range e) ∧ SecondCountableTopology (range e) := by
  have := t4 X
  obtain ⟨m⟩ := operator_exists X
  obtain ⟨q, ⟨H⟩⟩ := hh
  have := range_network m H.continuous e.continuous H.map_zero_left
    (q := q) H.map_one_left hy
  have : HereditarilyLindelofSpace (range e) := CountableNetwork.hereditarilyLindelof
  have hc : IsCountablyCompact (range e) := by
    rw [← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image e.continuous
  have := isCountablyCompact_iff_countablyCompactSpace.mp hc
  have : CompactSpace (range e) := LindelofSpace.compactSpace
  exact ⟨isCompact_iff_compactSpace.mpr inferInstance,
    Cardinals.Standard.secondCountable_of_compact⟩

/-- For a nullhomotopic injection the domain is itself compact and second
countable, and the map is a closed embedding. -/
theorem compact_domain {e : C(Y, X)} (hi : Function.Injective e) (hh : e.Nullhomotopic)
    (hy : HasCountableChainCondition Y) :
    CompactSpace Y ∧ SecondCountableTopology Y ∧ IsClosedEmbedding e := by
  have := t4 X
  obtain ⟨hc, ht⟩ := compact_range hh hy
  have := isCompact_iff_compactSpace.mp hc
  have h : IsClosedEmbedding (rangeFactorization e) := by
    refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
      ⟨e.continuous.rangeFactorization, rangeFactorization_injective.mpr hi, ?_⟩
    exact fun _ ha ↦
      (ha.isCountablyCompact.image e.continuous.rangeFactorization).isCompact.isClosed
  have := h.compactSpace
  exact ⟨inferInstance, h.isInducing.secondCountableTopology, e.continuous.isClosedEmbedding hi⟩

end TopologyByExample.MonotoneContraction
