/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionNoncompact
public import TopologyByExample.Spaces.DeletionDense
public import TopologyByExample.Spaces.DeletionRegular
public import TopologyByExample.Spaces.DeletionExtremal
public import TopologyByExample.Spaces.DeletionDispersion
import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Countable-deletion refinements

Refining by countable deletions separates semiregular subspaces and
countable dimension from covering selection properties. The examples
include Moore's L-space, the interval, Cantor space and Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type}

/-- The refinement of a set of cardinality aleph-one has that cardinality. -/
theorem cardinality (h : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk (CountableDeletion X) = Cardinal.aleph 1 := h

variable [TopologicalSpace X]

/-- On an uncountable Polish original the cardinality is the continuum. -/
theorem continuum [SecondCountableTopology X] [IsCompletelyMetrizableSpace X] [Uncountable X] :
    Cardinal.mk (CountableDeletion X) = Cardinal.continuum := by
  change Cardinal.mk X = Cardinal.continuum
  obtain ⟨f, _, _, hi⟩ := IsClosed.exists_nat_bool_injection_of_not_countable
    (isClosed_univ (X := X)) (fun h ↦ not_countable (countable_univ_iff.mp h))
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  simpa using Cardinal.mk_le_of_injective hi

/-- A point isolated before refinement remains isolated. -/
theorem isolated [HasIsolatedPoint X] : HasIsolatedPoint (CountableDeletion X) := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  refine ⟨mk x, ?_⟩
  have he : ({mk x} : Set (CountableDeletion X)) = out ⁻¹' {x} := rfl
  rw [he]
  exact hx.preimage continuousOut

/-- The refinement of a connected crowded T₁ Baire space stays connected. -/
theorem connected [PreconnectedSpace X] [T1Space X] [BaireSpace X]
    (hn : ¬HasIsolatedPoint X) : PreconnectedSpace (CountableDeletion X) :=
  preconnectedSpace (uncountable_open hn)

variable [T1Space X] [BaireSpace X] [HereditarilyLindelofSpace X] [Nonempty X] [SeparableSpace X]

/-- A closed countable set obstructs countable metacompactness. -/
theorem not_countablyMetacompact (hn : ¬HasIsolatedPoint X) :
    ¬CountablyMetacompactSpace (CountableDeletion X) :=
  (covering_failures hn).1

/-- A closed countable set obstructs subparacompactness. -/
theorem not_subparacompact (hn : ¬HasIsolatedPoint X) :
    ¬SubparacompactSpace (CountableDeletion X) :=
  (covering_failures hn).2

end TopologyByExample.CountableDeletion
