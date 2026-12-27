/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
import Mathlib.Tactic.TypeStar

/-!
# Finite cellularity and discrete sets in powers

A single proper nonempty open set gives a discrete copy of the index
set in a power. A pair of disjoint nonempty opens yields a disjoint
sequence of nonempty cylinders when the index set is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

/-- A family of coordinates distinguishing one point each gives a discrete subset. -/
theorem exists_discrete_range_power (U : Set X) (ho : IsOpen U)
    {a b : X} (ha : a ∈ U) (hb : b ∉ U) :
    ∃ f : ι → ι → X, Injective f ∧ IsDiscrete (range f) := by
  classical
  let f (i j : ι) := if j = i then a else b
  have key (i j : ι) : f j i ∈ U ↔ i = j := by
    by_cases he : i = j <;> simp [f, he, ha, hb]
  refine ⟨f, fun i j he ↦ (key i j).mp (he ▸ (key i i).mpr rfl), ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨_, ho.preimage (continuous_apply i), subset_antisymm ?_
    (singleton_subset_iff.mpr ⟨(key i i).mpr rfl, mem_range_self i⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  exact congrArg f ((key i j).mp hx).symm

/-- Infinite powers with only finite discrete subspaces have indiscrete factors. -/
theorem NoInfiniteDiscreteSubspace.indiscrete_of_power [Infinite ι]
    [h : NoInfiniteDiscreteSubspace (ι → X)] : IndiscreteTopology X := by
  have all (U : Set X) (ho : IsOpen U) (a b : X) (ha : a ∈ U) : b ∈ U := by
    by_contra hb
    obtain ⟨f, hi, hd⟩ := exists_discrete_range_power (ι := ι) U ho ha hb
    exact (infinite_range_of_injective hi) (h.out _ hd)
  exact indiscrete_iff_forall_inseparable.mpr fun a b ↦
    inseparable_iff_forall_isOpen.mpr fun U ho ↦ ⟨all U ho a b, all U ho b a⟩

/-- Countability of the topology of an infinite power forces indiscreteness. -/
theorem CountablyManyOpenSets.indiscrete_of_power [Infinite ι]
    [CountablyManyOpenSets (ι → X)] : IndiscreteTopology X := by
  have := NoInfiniteDiscreteSubspace.of_countablyManyOpenSets (X := ι → X)
  exact NoInfiniteDiscreteSubspace.indiscrete_of_power (ι := ι)

/-- The regular open algebra of an infinite power can be countable only
when any two nonempty opens of the factor meet. -/
theorem CountablyManyRegularOpenSets.hyperconnected_of_power [Infinite ι]
    [CountablyManyRegularOpenSets (ι → X)] : PreirreducibleSpace X := by
  classical
  apply (preirreducibleSpace_iff_open_dense X).mpr
  rintro U hu ⟨a, ha⟩ x
  apply mem_closure_iff.mpr
  intro V hv hx
  by_contra hn
  let e := Infinite.natEmbedding ι
  let B (n : ℕ) := {f : ι → X | f (e n) ∈ V} ∩
    ⋂ i ∈ Finset.range n, {f : ι → X | f (e i) ∈ U}
  have ho (n : ℕ) : IsOpen (B n) :=
    (hv.preimage (continuous_apply _)).inter (isOpen_biInter_finset fun i _ ↦
      hu.preimage (continuous_apply (e i)))
  have hne (n : ℕ) : (B n).Nonempty := by
    refine ⟨fun j ↦ if j = e n then x else a, ?_, ?_⟩
    · simpa using hx
    refine mem_iInter₂.mpr fun i hi ↦ ?_
    have h : e i ≠ e n := e.injective.ne (Finset.mem_range.mp hi).ne
    simpa [h] using ha
  have hd {m n : ℕ} (hmn : m < n) : Disjoint (B m) (B n) := by
    refine disjoint_left.mpr fun f hf hg ↦ ?_
    exact hn ⟨f (e m), hf.1, mem_iInter₂.mp hg.2 m (Finset.mem_range.mpr hmn)⟩
  exact noCellularSequence B ho hne fun _ _ h ↦
    h.lt_or_gt.elim hd fun h' ↦ (hd h').symm

end TopologyByExample
