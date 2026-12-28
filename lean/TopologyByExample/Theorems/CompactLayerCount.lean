/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BasisMultiplicity
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Theorems.DiscreteCoversSize
import TopologyByExample.Theorems.SeparableSubmaximalDiscrete

/-!
# Counting compact subspaces using a σ-locally countable base

A compact subspace is second countable, so its discrete subspaces
are countable. This also settles the submaximal case, since there
the complement of a countable dense set is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HasSigmaLocallyCountableBase

open BasisMultiplicity

variable {X : Type*} [TopologicalSpace X]

private theorem compact_second (h : HasSigmaLocallyCountableBase X) {K : Set X}
    (hk : IsCompact K) : SecondCountableTopology K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : WeaklyLindelofSpace K := .of_lindelof
  exact (sigmaLocallyCountable.mpr
    ((sigmaLocallyCountable.mp h).of_isInducing IsInducing.subtypeVal)).secondCountable

/-- A compact subspace is countable when the whole space is σ-discrete. -/
theorem compactSets_of_sigmaDiscrete (h : HasSigmaLocallyCountableBase X)
    [SigmaDiscreteSpace X] : CompactSetsCountable X := by
  intro K hk
  have := h.compact_second hk
  have : CountableSpread K := countableSpread_of_hereditarilyLindelof
  have : SigmaDiscreteSpace K :=
    .of_injective continuous_subtypeVal Subtype.val_injective
  exact SigmaDiscreteSpace.countable

/-- Compact subspaces are countable in the submaximal case as well. -/
theorem compactSets_of_submaximal (h : HasSigmaLocallyCountableBase X)
    (hs : SubmaximalSpace X) : CompactSetsCountable X := by
  intro K hk
  have := h.compact_second hk
  have : CountableSpread K := countableSpread_of_hereditarilyLindelof
  have : SubmaximalSpace K := hs.of_isEmbedding .subtypeVal
  have := this.sigmaDiscrete
  exact SigmaDiscreteSpace.countable

end TopologyByExample.HasSigmaLocallyCountableBase
