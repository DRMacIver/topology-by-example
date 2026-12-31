/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialCore
public import TopologyByExample.Theorems.CompactClassesDimension
public import TopologyByExample.Theorems.PartialLiftHomology
public import TopologyByExample.Theorems.SymmetricOrderTwoLifts
public import TopologyByExample.Theorems.NetworkExtent

/-!
# Partial lifts from compact point closures

Families of loops and of homotopies need only a finite disjoint union
of compact metric domains. Countable compactness can therefore be used
in the core argument without any global compactness requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LiftedGroups

open TailDimension CWComplexes

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]

/-- It suffices to have compact point closures, with no assumption on
arbitrary closed countably compact subspaces. -/
theorem of_point_closures (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hs : SemilocallySimple X) : LiftedGroups X := by
  classical
  apply FreeCharts.partial_lifts_sequential hs
  rintro _ hk ⟨Y, _, _, _, f, hf, rfl⟩
  apply boundedRefinements hk
  exact fun _ hd hc he ↦ bounded_core_of_sequential_image hp hd hc he hf

theorem compact_neighbourhood_closures [LocallyRelativelyCompactSpace X]
    (hs : SemilocallySimple X) : LiftedGroups X :=
  of_point_closures isCompact_closure_singleton_of_locallyRelativelyCompact hs

theorem half (hh : THalfSpace X) (hs : SemilocallySimple X) : LiftedGroups X :=
  of_point_closures (compact_singleton_half DimAtMostOneSpace.out hh) hs

variable [CountablyMetacompactSpace X]

theorem layers [CountableDimensionalSpace X] (hs : SemilocallySimple X) : LiftedGroups X :=
  of_point_closures (compact_singleton_layers DimAtMostOneSpace.out) hs

theorem dispersion [HasCountableDispersionSet X] (hs : SemilocallySimple X) : LiftedGroups X :=
  of_point_closures (compact_singleton_dispersion DimAtMostOneSpace.out) hs

theorem network [SigmaLocallyFiniteNetwork X] (hs : SemilocallySimple X) : LiftedGroups X :=
  of_point_closures SigmaLocallyFiniteNetwork.compact_point_closure hs

end TopologyByExample.LiftedGroups
