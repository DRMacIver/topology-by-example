/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaNormalLocal
public import TopologyByExample.Theorems.AlphaCompactParacompact
public import TopologyByExample.Theorems.AlphaParacompact
public import TopologyByExample.Theorems.InducedTightness
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Strict Fréchet selection by complete normality and hereditary paracompactness

Compact neighbourhoods capture all simultaneous ultrafilter limits at
the chosen point. Hereditary paracompactness first gives the Fréchet
property. Countable tightness then lets us work on closed separable
subspaces, which are hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.NormalLimits

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X] [LocallyCompactSpace X]
  [HereditarilyParacompactSpace X]

/-- The assumption on specialization chains gives both selection properties
even without the T₀ axiom. -/
theorem selection (hg : GenericGDelta X) : Space .one X ∧ StrictlyFrechetUrysohn X := by
  have := (capture hg).frechet_of_paracompact
  have ht : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  have hc (C : Set X) (h : IsClosed C) [SeparableSpace C] : FirstCountableTopology C := by
    have := h.locallyCompactSpace
    have : CompletelyNormalSpace C := IsInducing.subtypeVal.completelyNormalSpace
    have : HereditarilyParacompactSpace C :=
      HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
    have := hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact (X := C)
    exact first_of_lindelof (.inl (CountablyTightSpace.subtype C))
  have hs := selection_of_separable (X := X) fun C h _ ↦ hc C h
  exact ⟨hs.1, hs.2 ht⟩

/-- Countable tightness or a decomposition isolating the generic points
suffices for strict Fréchet selection. -/
theorem strict (h : CountablyTightSpace X ∨ TDSpace X ∨ CountableDimensionalSpace X ∨
    HasCountableDispersionSet X) : StrictlyFrechetUrysohn X :=
  (selection (generic h)).2

end TopologyByExample.Alpha.NormalLimits
