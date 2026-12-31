/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypeDispersion
public import TopologyByExample.Theorems.DimensionSpecializations
public import TopologyByExample.Theorems.CountableCompactSubsets
import all TopologyByExample.Theorems.AlphaCwhTypePseudo

/-!
# Countable compact subsets and closed specialisations

A countable compact subset itself serves as the countable exceptional
set in the compact closure test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- Countable dimension bounds chains in the specialisation order. -/
theorem closed_dimension_points [T0Space X] [CountablyMetacompactSpace X]
    [CountableDimensionalSpace X] (x : X) :
    ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) := by
  obtain ⟨p, hp, hx⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hx, hp⟩

variable [CollectionwiseHausdorffSpace X]

/-- The countable exceptions may include the entire compact set. -/
theorem compact_closure_countable
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {K : Set X} (hk : IsCompact K) (hc : K.Countable) : IsCompact (closure K) :=
  compact_closure_of_exceptions pts hk hc fun _ hx hn ↦ (hn hx).elim

/-- Weak local compactness suffices if all compacta are countable. -/
theorem local_countable [WeaklyLocallyCompactSpace X] (h : CompactSetsCountable X)
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    (compact_closure_countable pts hk (h K hk)).of_isClosed_subset isClosed_closure
      (closure_mono interior_subset)⟩

variable [CountablyParacompactSpace X]

/-- The shrinking argument works whenever all compact sets have compact closure. -/
theorem pseudo_of_compact_closures (hp : PointwiseCountableType X)
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K)) : PseudonormalSpace X :=
  pseudo_of_shrinks (fun hf ↦ shrink_of_type pts hp hc hf)

/-- First countability at each closed point supplies the outer base. -/
theorem pseudo_first_dimension [FirstCountableTopology X] [T0Space X]
    [CountableDimensionalSpace X] : PseudonormalSpace X :=
  pseudo_of_first closed_dimension_points

/-- Countability supplies compact closures for the shrinking argument. -/
theorem pseudo_type_countable (h : CompactSetsCountable X) (hp : PointwiseCountableType X)
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    PseudonormalSpace X :=
  pseudo_of_shrinks (fun hf ↦ shrink_of_type pts hp (fun K hk ↦
    compact_closure_countable pts hk (h K hk)) hf)

end TopologyByExample.CollectionwiseHausdorffSpace
