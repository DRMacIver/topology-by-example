/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellularSequences
import Mathlib.Tactic.TypeStar

/-!
# Finiteness of the regular open algebra

An arbitrary cellular family gives as many distinct regular open sets
as there are subsets of the family. In the opposite direction, when
there are only finitely many irreducible components, a regular open
set is determined by the components it meets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A cellular family codes all subsets of its index set in the regular open algebra. -/
theorem exists_regularOpen_injection {ι : Type*} (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) :
    Nonempty (Set ι ↪ {V : Set X | IsRegularOpen V}) := by
  let W : Set ι → Set X := fun s ↦ ⋃ i ∈ s, U i
  let j : Set ι → {V : Set X | IsRegularOpen V} :=
    fun s ↦ ⟨interior (closure (W s)), isRegularOpen_interior_closure _⟩
  have key (s : Set ι) (i : ι) : i ∈ s ↔ (U i ∩ (j s).val).Nonempty := by
    constructor
    · intro hi
      obtain ⟨x, hx⟩ := hn i
      have hh : U i ⊆ W s := subset_biUnion_of_mem hi
      exact ⟨x, hx, interior_maximal (hh.trans subset_closure) (ho i) hx⟩
    · rintro ⟨x, hx, hx'⟩
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp
        (show x ∈ closure (W s) from interior_subset hx') (U i) ((ho i).mem_nhds hx)
      obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp hy'
      have h : i = k := by
        by_contra hne
        exact disjoint_left.mp (hd hne) hy hyk
      exact h.symm ▸ hk
  refine ⟨⟨j, fun s t h ↦ Set.ext fun i ↦ ?_⟩⟩
  rw [key s i, key t i, h]

/-- There is no countably infinite regular open algebra. A countable one rules out
a cellular sequence. -/
theorem CountablyManyRegularOpenSets.noCellularSequence [CountablyManyRegularOpenSets X] :
    NoCellularSequence X := by
  intro U ho hn hd
  obtain ⟨e⟩ := exists_regularOpen_injection U ho hn hd
  have h := Cardinal.mk_le_aleph0_iff.mpr e.injective.countable
  rw [Cardinal.mk_set, Cardinal.mk_nat] at h
  exact (Cardinal.cantor _).not_ge h

/-- A regular open set is determined by the irreducible components it meets. -/
theorem finite_regularOpen_of_finite_components (h : (irreducibleComponents X).Finite) :
    {U : Set X | IsRegularOpen U}.Finite := by
  refine (h.powerset.image fun F ↦ interior (⋃₀ F)).subset ?_
  intro U hu
  change IsRegularOpen U at hu
  let F := {Z ∈ irreducibleComponents X | (Z ∩ U).Nonempty}
  have hs : F ⊆ irreducibleComponents X := sep_subset _ _
  refine ⟨F, hs, ?_⟩
  have he : closure U = ⋃₀ F := by
    refine subset_antisymm (closure_minimal ?_ ((h.subset hs).isClosed_sUnion
      fun Z hz ↦ isClosed_of_mem_irreducibleComponents Z (hs hz))) ?_
    · intro x hx
      exact mem_sUnion.mpr ⟨irreducibleComponent x,
        ⟨irreducibleComponent_mem_irreducibleComponents x, x, mem_irreducibleComponent, hx⟩,
        mem_irreducibleComponent⟩
    · rintro x ⟨Z, ⟨hz, hne⟩, hx⟩
      exact closure_mono inter_subset_right
        (subset_closure_inter_of_isPreirreducible_of_isOpen hz.1.2 hu.isOpen hne hx)
  exact (congrArg interior he.symm).trans hu

/-- Each of these characterizations of finite cellularity also detects the countable
threshold for the regular open count. -/
theorem countablyManyRegularOpenSets_iff_components :
    CountablyManyRegularOpenSets X ↔ (irreducibleComponents X).Finite :=
  ⟨fun _ ↦ CountablyManyRegularOpenSets.noCellularSequence.finite_components,
    fun h ↦ (finite_regularOpen_of_finite_components h).countable.to_subtype⟩

/-- The countable threshold is equivalent to finiteness. -/
theorem CountablyManyRegularOpenSets.finite [h : CountablyManyRegularOpenSets X] :
    {U : Set X | IsRegularOpen U}.Finite :=
  finite_regularOpen_of_finite_components (countablyManyRegularOpenSets_iff_components.mp h)

/-- If there is no cellular sequence then the regular open algebra is finite. -/
theorem NoCellularSequence.countablyManyRegularOpenSets (h : NoCellularSequence X) :
    CountablyManyRegularOpenSets X :=
  countablyManyRegularOpenSets_iff_components.mpr h.finite_components

end TopologyByExample
