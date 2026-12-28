/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaireCriteria
public import TopologyByExample.Theorems.DimensionSmallClasses
public import TopologyByExample.Theorems.SubmaximalComponents
public import TopologyByExample.Theorems.TinyBundle049

/-!
# Countable dimension on irreducible closed sets

For quasi-sobriety of a completely Baire space, the countable dimension
condition need only hold on each irreducible closed set. This also gives
a cardinal criterion for submaximal Baire spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem generic_of_dimension (h : CompletelyBaire X)
    (hd : ∀ F : Set X, IsIrreducible F → IsClosed F → CountableDimensionalSpace F) :
    QuasiSober X := by
  constructor
  intro F hi hc
  have : IrreducibleSpace F := Subtype.irreducibleSpace hi
  have := h F hc
  have := hd F hi hc
  obtain ⟨x, hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := F)
  refine ⟨x.val, isGenericPoint_def.mpr (subset_antisymm
    (closure_minimal (singleton_subset_iff.mpr x.property) hc) ?_)⟩
  intro y hy
  have he : x ⤳ (⟨y, hy⟩ : F) := specializes_iff_mem_closure.mpr (hx _)
  exact (he.map continuous_subtypeVal).mem_closure

/-- Countable-dimensional completely Baire spaces have generic points on
all irreducible closed sets. -/
theorem CompletelyBaire.quasiSober_of_countableDimensional [CountableDimensionalSpace X]
    (h : CompletelyBaire X) : QuasiSober X :=
  generic_of_dimension h fun _ _ _ ↦ CountableDimensionalSpace.of_isInducing IsInducing.subtypeVal

/-- Below every measurable cardinal, the irreducible closed subsets of a
submaximal Baire space are countable-dimensional door spaces. -/
theorem SubmaximalSpace.quasiSober_of_baire [BaireSpace X] [hb : BelowMeasurable X]
    (h : SubmaximalSpace X) : QuasiSober X := by
  apply generic_of_dimension (CompletelyBaire.of_nodec h.nodec)
  intro F hi _
  have : PreirreducibleSpace F := isPreirreducible_iff_preirreducibleSpace.mp hi.2
  have : DoorSpace F := (h.of_isEmbedding .subtypeVal).door
  have : BelowMeasurable F := BelowMeasurable.of_injective Subtype.val_injective hb
  exact DoorSpace.countableDimensional_of_below

end TopologyByExample
