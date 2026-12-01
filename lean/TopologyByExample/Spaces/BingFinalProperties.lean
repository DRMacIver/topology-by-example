/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingBasicProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.FullNormalityTransfers

/-!
# Remaining covering obstructions for Bing's space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace Cardinal
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- Michael's space is not weakly locally compact. -/
theorem michael_not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Michael := by
  intro h
  let := h
  exact michael_not_firstCountableTopology
    firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

/-- The full space inherits the local compactness obstruction from its closed subspace. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  let := h
  exact michael_not_weaklyLocallyCompactSpace
    isClosed_michael.isClosedEmbedding_subtypeVal.weaklyLocallyCompactSpace

/-- Bing's space is not fully T₄, because Michael's closed subspace is not. -/
theorem not_fullyT4Space : ¬ FullyT4Space Space := by
  intro h
  let := h
  exact michael_not_fullyT4Space
    (fullyT4Space_of_isClosedEmbedding isClosed_michael.isClosedEmbedding_subtypeVal)

end TopologyByExample.BingExampleG
