/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Finite
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Screening
public import Mathlib.Order.Disjointed

/-!
# Property C of countable-dimensional metrizable spaces

A clopen subcover of a Lindelöf zero-dimensional space can be indexed by the natural
numbers. Removing the earlier members from each clopen set gives a disjoint open
refinement. For a countable-dimensional space, use one such refinement on each
zero-dimensional subspace and extend it to the corresponding open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- A zero-dimensional Lindelöf space admits a disjoint open refinement of any open cover,
indexed by the original cover members. -/
theorem disjoint_open_refinement_of_zeroDimensional [ZeroDimensionalSpace X] [LindelofSpace X]
    {I : Type v} (U : I → Set X) (hu : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) ∧ ∀ x, ∃ i, x ∈ V i := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isOpen_empty, empty_subset _⟩,
      fun _ _ _ ↦ by simp, isEmptyElim⟩
  · have hlocal (x : X) : ∃ i B, IsClopen B ∧ x ∈ B ∧ B ⊆ U i := by
      obtain ⟨i, hi⟩ := hc x
      obtain ⟨B, hB, hx, hs⟩ := exists_isClopen_mem_of_isOpen (hu i) hi
      exact ⟨i, B, hB, hx, hs⟩
    choose label B hB hxB hBU using hlocal
    obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover B
      (fun x ↦ (hB x).isOpen) (fun x _ ↦ mem_iUnion.mpr ⟨x, hxB x⟩)
    let C (n : ℕ) := B (e n)
    let D := disjointed C
    have hopen (n : ℕ) : IsOpen (D n) := by
      rw [show D n = C n \ (Finset.Iio n).sup C from rfl, Finset.sup_set_eq_biUnion]
      exact (hB (e n)).isOpen.sdiff (isClosed_biUnion_finset fun j _ ↦ (hB (e j)).isClosed)
    have hD (x : X) : x ∈ ⋃ n, D n := by
      rw [show (⋃ n, D n) = ⋃ n, C n from iUnion_disjointed]
      exact he (mem_univ x)
    let V (i : I) := ⋃ n, ⋃ _ : label (e n) = i, D n
    refine ⟨V, fun i ↦ ⟨isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hopen n, ?_⟩,
      ?_, fun x ↦ ?_⟩
    · refine iUnion₂_subset fun n h ↦ ?_
      exact (disjointed_subset C n).trans (h ▸ hBU (e n))
    · intro i j hij
      refine disjoint_left.mpr fun x hxi hxj ↦ ?_
      obtain ⟨a, rfl, hxa⟩ := mem_iUnion₂.mp hxi
      obtain ⟨b, rfl, hxb⟩ := mem_iUnion₂.mp hxj
      exact disjoint_left.mp (disjoint_disjointed C
        (fun h ↦ hij (congrArg (fun n ↦ label (e n)) h))) hxa hxb
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hD x)
      exact ⟨label (e n), mem_iUnion₂.mpr ⟨n, rfl, hn⟩⟩

/-- Second-countable metrizable countable-dimensional spaces have property C. -/
theorem propertyC_of_countableDimensional [SecondCountableTopology X] [MetrizableSpace X]
    [CountableDimensionalSpace X] : RecentProgress3Part1.IsCSpace X := by
  obtain ⟨S, hS, hdim⟩ := CountableDimensionalSpace.out (X := X)
  refine propertyC_of_screens fun {κ} U hu ↦ ?_
  have hrow (n : ℕ) : ∃ V : κ n → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U n i) ∧
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) ∧ ∀ x ∈ S n, ∃ i, x ∈ V i := by
    have : ZeroDimensionalSpace ↥(S n) := hdim n
    obtain ⟨W, hw, hd, hc⟩ := disjoint_open_refinement_of_zeroDimensional
      (fun i ↦ (Subtype.val : S n → X) ⁻¹' U n i)
      (fun i ↦ ((hu n).1 i).preimage continuous_subtypeVal) (fun x ↦ (hu n).2 x.val)
    obtain ⟨V, hv, hd'⟩ := extend_row (hu n).1 W hw hd
    refine ⟨V, fun i ↦ ⟨(hv i).1, (hv i).2.1⟩, hd', fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := hc ⟨x, hx⟩
    exact ⟨i, (hv i).2.2 hi⟩
  choose V hv hd hc using hrow
  refine ⟨V, hv, hd, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hS.symm ▸ mem_univ x : x ∈ ⋃ n, S n)
  obtain ⟨i, hi⟩ := hc n x hn
  exact ⟨n, i, hi⟩

/-- Compact metrizable spaces of finite covering dimension have property C. -/
theorem propertyC_of_coveringDimLe {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {d : ℕ} (h : CoveringDimLe d X) : RecentProgress3Part1.IsCSpace X := by
  have : FiniteDimensionalSpace X :=
    ⟨d, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact propertyC_of_countableDimensional

end TopologyByExample.OpenProblems.CoverTests
