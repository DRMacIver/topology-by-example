/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import all TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Finite covers by zero-dimensional subspaces

Each subspace contributes at most one member of a shrinking at any given point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.PolishSpaces

/-- A space is a finite union of zero-dimensional subspaces. -/
@[expose] def HasFiniteZeroCover (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type) (_ : Finite ι) (U : ι → Set X), (⋃ i, U i) = univ ∧ ∀ i, ZeroDimensionalSpace (U i)

theorem hasFiniteZeroCover_of_union {X : Type*} [TopologicalSpace X] {ι : Type} [Finite ι]
    (S : Set X) (U : ι → Set X) (hcov : S ∪ ⋃ i, U i = univ) (hS : ZeroDimensionalSpace S)
    (hU : ∀ i, ZeroDimensionalSpace (U i)) : HasFiniteZeroCover X := by
  refine ⟨Option ι, inferInstance, fun o ↦ o.elim S U, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · have hx : x ∈ S ∪ ⋃ i, U i := by rw [hcov]; trivial
    rcases hx with h | h
    · exact mem_iUnion.2 ⟨none, h⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 h
      exact mem_iUnion.2 ⟨some i, hi⟩
  · rintro (_ | i)
    exacts [hS, hU i]

/-- A separable metric space covered by finitely many zero-dimensional subspaces
has finite covering dimension. -/
theorem finiteDimensional_of_finite_zero_cover {X : Type} [MetricSpace X]
    [SecondCountableTopology X] {ι : Type} [Finite ι] (U : ι → Set X)
    (hcov : (⋃ i, U i) = univ) (hz : ∀ i, ZeroDimensionalSpace (U i)) :
    FiniteDimensionalSpace X := by
  classical
  refine ⟨Nat.card ι, fun m V hVo hVcov ↦ ?_⟩
  choose G hGo hGd hGV hUG using fun i ↦
    @metric_open_disjoint_cover_of_zd_subset X _ _ m (U i) (hz i) V hVo
      (by rw [hVcov]; exact subset_univ _)
  refine ⟨fun j ↦ ⋃ i, G i j, fun j ↦ isOpen_iUnion fun i ↦ hGo i j,
    fun j ↦ iUnion_subset fun i ↦ hGV i j, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hcov]; trivial)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hUG i hi)
    exact mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨i, hj⟩⟩
  · intro x
    let S : Set (Fin m) := {j | x ∈ ⋃ i, G i j}
    choose f hf using fun j : S ↦ mem_iUnion.mp j.property
    have hinj : Function.Injective f := by
      intro j k heq
      apply Subtype.ext
      by_contra hne
      exact disjoint_left.mp (hGd (f k) hne) (heq ▸ hf j) (hf k)
    exact (Nat.card_le_card_of_injective f hinj).trans (Nat.le_succ _)

end TopologyByExample.PolishSpaces
