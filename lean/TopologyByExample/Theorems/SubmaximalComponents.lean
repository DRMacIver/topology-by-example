/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.FiniteCellularityIsolated
public import TopologyByExample.Theorems.DoorSigmaDiscrete
import TopologyByExample.Theorems.DimensionSmallClasses
import Mathlib.Tactic.TypeStar

/-!
# Irreducible components of submaximal spaces

The components are door spaces. When there are finitely many of them,
countable dimension and the cardinality bound below every measurable
cardinal each suffice for a σ-discrete cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a hyperconnected submaximal space each subset is open or closed. -/
theorem door [PreirreducibleSpace X] (h : SubmaximalSpace X) : DoorSpace X := by
  constructor
  intro A
  rcases (interior A).eq_empty_or_nonempty with he | hn
  · exact .inr (iff_empty_interior.mp h _ he)
  exact .inl (h _ ((isOpen_interior.dense hn).mono interior_subset))

variable [CountablyManyRegularOpenSets X]

/-- Finite cellularity bounds the isolated points, and submaximality bounds
the other points of each compact set. -/
theorem anticompact_of_regularOpens (h : SubmaximalSpace X) : AnticompactSpace X := by
  constructor
  intro K hk
  let I := {x : X | IsOpen ({x} : Set X)}
  have hf : (K \ I).Finite := h.finite_nonisolated hk sdiff_subset fun _ hx ↦ hx.2
  exact (hf.union CountablyManyRegularOpenSets.finite_isolated).subset
    (fun _ hx ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩)

private theorem sigmaDiscrete_components (h : SubmaximalSpace X)
    (hd : ∀ A : Set X, DoorSpace A → SigmaDiscreteSpace A) : SigmaDiscreteSpace X := by
  rcases isEmpty_or_nonempty X with he | hn
  · exact SigmaDiscreteSpace.of_countable
  obtain ⟨x⟩ := hn
  have hf := countablyManyRegularOpenSets_iff_components (X := X) |>.mp inferInstance
  obtain ⟨A, ha⟩ := hf.countable.exists_eq_range
    ⟨_, irreducibleComponent_mem_irreducibleComponents x⟩
  have hc := sUnion_irreducibleComponents (X := X)
  rw [ha, sUnion_range] at hc
  refine SigmaDiscreteSpace.of_iUnion A (fun n ↦ hd _ ?_) hc
  have hm : A n ∈ irreducibleComponents X := ha.symm ▸ mem_range_self n
  have : PreirreducibleSpace (A n) :=
    isPreirreducible_iff_preirreducibleSpace.mp hm.1.2
  exact (h.of_isEmbedding .subtypeVal).door

/-- Countable dimension yields a σ-discrete cover when the submaximal
space has only countably many regular opens. -/
theorem sigmaDiscrete_of_regularOpens_dimensional [CountableDimensionalSpace X]
    (h : SubmaximalSpace X) : SigmaDiscreteSpace X := by
  refine h.sigmaDiscrete_components fun A _ ↦ ?_
  have : CountableDimensionalSpace A := CountableDimensionalSpace.of_isInducing
    IsInducing.subtypeVal
  exact DoorSpace.sigmaDiscrete_of_countableDimensional

/-- The cardinality bound below every measurable cardinal gives a σ-discrete
cover when the submaximal space has only countably many regular opens. -/
theorem sigmaDiscrete_of_regularOpens_below [hb : BelowMeasurable X]
    (h : SubmaximalSpace X) : SigmaDiscreteSpace X := by
  refine h.sigmaDiscrete_components fun A _ ↦ ?_
  have : BelowMeasurable A := BelowMeasurable.of_injective Subtype.val_injective hb
  have : CountableDimensionalSpace A := DoorSpace.countableDimensional_of_below
  exact DoorSpace.sigmaDiscrete_of_countableDimensional

end TopologyByExample.SubmaximalSpace
