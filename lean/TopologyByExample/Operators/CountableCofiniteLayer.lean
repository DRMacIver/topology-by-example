/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteLayerTransfers
public import TopologyByExample.Theorems.DiscreteCoversUnions
public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Countable cofinite layers and discrete covers

The countable version of the cofinite layer construction adds
only countably many closed singletons to a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CofiniteLayer

variable {X : Type*} [TopologicalSpace X]

private def layers : ℕ → Set (CofiniteLayer X ℕ)
  | 0 => range old
  | n + 1 => {fresh n}

private theorem closed_layers : ∀ n, IsClosed (layers (X := X) n)
  | 0 => closed_old.isClosed_range
  | n + 1 => isClosed_fresh n

omit [TopologicalSpace X] in
private theorem cover_layers : (⋃ n, layers (X := X) n) = univ := by
  refine eq_univ_of_forall ?_
  rintro (x | n)
  · exact mem_iUnion.mpr ⟨0, mem_range_self x⟩
  exact mem_iUnion.mpr ⟨n + 1, mem_singleton _⟩

theorem everySubsetGDelta_iff :
    EverySubsetGDelta (CofiniteLayer X ℕ) ↔ EverySubsetGDelta X := by
  refine ⟨EverySubsetGDelta.of_injective
    (closed_old (Y := ℕ)).continuous closed_old.injective, fun h ↦
    EverySubsetGDelta.of_closed_iUnion layers closed_layers ?_ cover_layers⟩
  rintro (_ | n)
  · exact (EverySubsetGDelta.invariant closed_old.isEmbedding.toHomeomorph).mp h
  change EverySubsetGDelta ({fresh n} : Set (CofiniteLayer X ℕ))
  exact fun _ ↦ (isOpen_discrete _).isGδ

theorem deltaSetSpace_iff :
    DeltaSetSpace (CofiniteLayer X ℕ) ↔ DeltaSetSpace X := by
  refine ⟨DeltaSetSpace.of_injective
    (closed_old (Y := ℕ)).continuous closed_old.injective, fun h ↦
    DeltaSetSpace.of_closed_iUnion layers closed_layers ?_ cover_layers⟩
  rintro (_ | n)
  · exact (DeltaSetSpace.invariant closed_old.isEmbedding.toHomeomorph).mp h
  change DeltaSetSpace ({fresh n} : Set (CofiniteLayer X ℕ))
  exact EverySubsetGDelta.deltaSet fun _ ↦ (isOpen_discrete _).isGδ

theorem sigmaDiscrete_iff :
    SigmaDiscreteSpace (CofiniteLayer X ℕ) ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.of_injective
    (closed_old (Y := ℕ)).continuous closed_old.injective,
    fun h ↦ SigmaDiscreteSpace.of_iUnion layers ?_ cover_layers⟩
  rintro (_ | n)
  · exact (SigmaDiscreteSpace.invariant closed_old.isEmbedding.toHomeomorph).mp h
  change SigmaDiscreteSpace ({fresh n} : Set (CofiniteLayer X ℕ))
  exact SigmaDiscreteSpace.of_countable

theorem sigmaClosedDiscrete_iff :
    SigmaClosedDiscreteSpace (CofiniteLayer X ℕ) ↔ SigmaClosedDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaClosedDiscreteSpace.of_injective
    (closed_old (Y := ℕ)).continuous closed_old.injective,
    fun h ↦ SigmaClosedDiscreteSpace.of_closed_iUnion layers closed_layers ?_ cover_layers⟩
  rintro (_ | n)
  · exact (SigmaClosedDiscreteSpace.invariant closed_old.isEmbedding.toHomeomorph).mp h
  change SigmaClosedDiscreteSpace ({fresh n} : Set (CofiniteLayer X ℕ))
  exact SigmaClosedDiscreteSpace.of_discrete

theorem weaklySigmaDiscrete_iff :
    WeaklySigmaDiscreteSpace (CofiniteLayer X ℕ) ↔ WeaklySigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ WeaklySigmaDiscreteSpace.of_injective
    (closed_old (Y := ℕ)).continuous closed_old.injective,
    fun h ↦ WeaklySigmaDiscreteSpace.of_closed_iUnion layers closed_layers ?_ cover_layers⟩
  rintro (_ | n)
  · exact (WeaklySigmaDiscreteSpace.invariant closed_old.isEmbedding.toHomeomorph).mp h
  change WeaklySigmaDiscreteSpace ({fresh n} : Set (CofiniteLayer X ℕ))
  have : SigmaClosedDiscreteSpace ({fresh n} : Set (CofiniteLayer X ℕ)) :=
    SigmaClosedDiscreteSpace.of_discrete
  exact SigmaClosedDiscreteSpace.weaklySigmaDiscrete

theorem countableDimensional_iff :
    CountableDimensionalSpace (CofiniteLayer X ℕ) ↔ CountableDimensionalSpace X := by
  refine ⟨fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding
    (closed_old (Y := ℕ)).isEmbedding,
    fun h ↦ PolishSpaces.countableDimensional_of_countable_cover layers cover_layers ?_⟩
  rintro (_ | n)
  · exact (Homeomorph.countableDimensionalSpace_iff closed_old.isEmbedding.toHomeomorph).mp h
  change CountableDimensionalSpace ({fresh n} : Set (CofiniteLayer X ℕ))
  exact PolishSpaces.countableDimensional_of_subsingleton

theorem compactSetsCountable_iff :
    CompactSetsCountable (CofiniteLayer X ℕ) ↔ CompactSetsCountable X := by
  refine ⟨fun h ↦ h.of_injective
    (closed_old (Y := ℕ)).continuous closed_old.injective, fun h K hk ↦ ?_⟩
  have hK := h _ ((compact_iff K).mp hk)
  refine ((hK.image old).union (countable_range (fresh : ℕ → CofiniteLayer X ℕ))).mono ?_
  rintro (x | n) hx
  · exact .inl ⟨x, hx, rfl⟩
  exact .inr (mem_range_self n)

end TopologyByExample.CofiniteLayer
