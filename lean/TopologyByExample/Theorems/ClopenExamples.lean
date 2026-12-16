/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Operators.ConsolidatedPart01
public import Mathlib.Topology.Order.SuccPred

/-!
# Clopen bases on ordered spaces and a countable dense homogeneous space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a T₁ space with a single nonisolated point, its neighbourhoods are clopen. -/
theorem zeroDimensional_of_almostDiscrete {X : Type*} [TopologicalSpace X] [T1Space X]
    [AlmostDiscreteSpace X] : ZeroDimensionalSpace X := by
  obtain ⟨p, _, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  apply ZeroDimensionalSpace.of_isTopologicalBasis (u := {s : Set X | IsClopen s}) (fun _ h ↦ h)
  apply isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsClopen.isOpen hs)
  intro x U hx ho
  by_cases h : x = p
  · subst x
    refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ho⟩, hx, Subset.rfl⟩
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    have hne : y ≠ p := fun e ↦ hy (e.symm ▸ hx)
    exact Filter.mem_of_superset ((hi y hne).mem_nhds rfl) (singleton_subset_iff.mpr hy)
  · exact ⟨{x}, ⟨isClosed_singleton, hi x h⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- A linear order with successors has a clopen basis of left-open intervals
with a right endpoint, together with the singleton minimum when it exists. -/
theorem zeroDimensional_of_succOrder (X : Type*) [LinearOrder X] [SuccOrder X]
    [TopologicalSpace X] [OrderTopology X] : ZeroDimensionalSpace X := by
  apply ZeroDimensionalSpace.of_isTopologicalBasis (u := {s : Set X | IsClopen s}) (fun _ h ↦ h)
  apply isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ IsClopen.isOpen hs)
  intro x U hx ho
  by_cases h : IsMin x
  · exact ⟨{x}, ⟨isClosed_singleton, SuccOrder.isOpen_singleton_of_isMin h⟩,
      rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨y, hy, hu⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) (not_isMin_iff.mp h)
  refine ⟨Ioc y x, ?_, ⟨hy, le_rfl⟩, hu⟩
  rw [← Ioi_inter_Iic]
  exact (show IsClopen (Ioi y) from
    ⟨isOpen_compl_iff.mp (by simpa using (SuccOrder.isOpen_Iic (a := y))), isOpen_Ioi⟩).inter
    ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩

open OpenProblems.Solutions

/-- Countable-cofinality ordinals form a subspace of a well order. -/
theorem countableCofinality_zeroDimensional :
    ZeroDimensionalSpace OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := by
  have : ZeroDimensionalSpace Ordinal.{0} := zeroDimensional_of_succOrder _
  have : ZeroDimensionalSpace CountableCofinalityOrdinals.Big :=
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing CountableCofinalityOrdinals.homeomorph.isInducing

/-- The scale construction gives a subspace of Baire space. -/
theorem cdhMetric_zeroDimensional :
    ZeroDimensionalSpace OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- Only the top point of the lexicographic order is nonisolated. -/
theorem lexTop_almostDiscrete :
    AlmostDiscreteSpace OpenProblemFrontierSpaces.LexOmegaOneIntTop := by
  refine ⟨⊤, ?_, fun _ hx ↦ TbeOp4855.isOpen_singleton_of_ne_top hx⟩
  intro ht
  have : DiscreteTopology TbeOp4855.Space := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    by_cases hx : x = ⊤
    · exact hx.symm ▸ ht
    exact TbeOp4855.isOpen_singleton_of_ne_top hx
  exact TbeOp4855.not_firstCountableTopology inferInstance

end TopologyByExample
