/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ZeroDimAndScatteredChar
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle023
public import TopologyByExample.Theorems.LeafBundle026
import Mathlib.Tactic.TypeStar

/-!
# Covering dimension zero and orderability

A pair of disjoint closed sets gives a two-member open cover by taking
complements. A shrinking of order one is clopen. In a metrizable space
this condition gives a compatible linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- A shrinking of order one for every two-set open cover gives ultranormality. -/
theorem ultranormal_of_coveringDimLe_zero (h : CoveringDimLe X 0) : UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  let U (i : Fin 2) := if i = 0 then Bᶜ else Aᶜ
  have ho : ∀ i, IsOpen (U i) := by
    intro i
    unfold U
    split
    · exact hb.isOpen_compl
    exact ha.isOpen_compl
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ A
    · exact ⟨0, by simpa only [U, ite_eq_left rfl] using (show x ∈ Bᶜ from disjoint_left.mp hd hx)⟩
    exact ⟨1, by simpa only [U, ite_eq_right (one_ne_zero : (1 : Fin 2) ≠ 0)] using
      (show x ∈ Aᶜ from hx)⟩
  obtain ⟨V, hv, hs, hu, hm⟩ := h 2 U ho hc
  have cover (x : X) : ∃ i, x ∈ V i := mem_iUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
  refine ⟨V 0, ⟨isOpen_compl_iff.mp ?_, hv 0⟩, ?_, ?_⟩
  · refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := cover x
    refine ⟨V i, fun y hy hy' ↦ ?_, hv i, hi⟩
    have he : i = 0 := ncard_le_one_iff_subsingleton.mp (hm y) hy hy'
    exact hx (he ▸ hi)
  · intro x hx
    obtain ⟨i, hi⟩ := cover x
    by_cases he : i = 0
    · exact he ▸ hi
    have hy := hs i hi
    simp only [U, ite_eq_right he] at hy
    exact (hy hx).elim
  intro x hx hx'
  have hy := hs 0 hx'
  simp only [U, ite_eq_left rfl] at hy
  exact hy hx

/-- Covering dimension at most zero is equivalent to ultranormality. -/
theorem coveringDimLe_zero_iff_ultranormal : CoveringDimLe X 0 ↔ UltranormalSpace X :=
  ⟨ultranormal_of_coveringDimLe_zero, fun _ ↦ Characterisations.coveringDimLe_zero_of_ultranormal⟩

/-- A metrizable space of covering dimension at most zero admits a compatible linear order. -/
theorem linearlyOrderable_of_coveringDimLe_zero [MetrizableSpace X] (h : CoveringDimLe X 0) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  have := ultranormal_of_coveringDimLe_zero h
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  have := ultraparacompact_of_ultranormal (X := X)
  exact OrderedPartition.orderable

end TopologyByExample
