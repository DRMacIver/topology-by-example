/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecNetwork
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.IndiscreteDenseSets
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Local countable k-networks in nodec spaces

The countability theorem applies to each neighbourhood. Passing to the
Kolmogorov quotient gives σ-compactness without a separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- A nodec space with a countable k-network is σ-compact. -/
theorem sigmaCompact_of_kNetwork [CountableKNetwork X] (h : NodecSpace X) :
    SigmaCompactSpace X := by
  have := (KolmogorovQuotient.countableKNetwork_iff (X := X)).mpr inferInstance
  have := h.kolmogorov.countable_of_kNetwork
  exact KolmogorovQuotient.sigmaCompactSpace_iff.mp sigmaCompactSpace_of_countable

variable [hl : LocallyCountableKNetwork X]

/-- Local countable k-networks in a T₀ nodec space give countable neighbourhoods. -/
theorem locallyCountable_of_kNetwork [T0Space X] (h : NodecSpace X) :
    LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hN⟩ := hl.out x
  have hn : NodecSpace S := h.of_isEmbedding .subtypeVal
  exact ⟨S, hs, countable_coe_iff.mp hn.countable_of_kNetwork⟩

/-- Local countable k-networks in a nodec space give σ-compact neighbourhoods. -/
theorem locallySigmaCompact_of_kNetwork (h : NodecSpace X) : LocallySigmaCompactSpace X :=
  hl.mono fun S _ ↦ isSigmaCompact_iff_sigmaCompactSpace.mpr
    ((show NodecSpace S from h.of_isEmbedding .subtypeVal).sigmaCompact_of_kNetwork)

end TopologyByExample.NodecSpace
