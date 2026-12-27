/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Clopen
import Mathlib.Basic.Denumerable
public import Mathlib.Order.Disjointed
public import Mathlib.Order.Interval.Finset.Nat

/-!
# From clopen covers to clopen partitions

In a Lindelöf space, failure of the finite-subcover property for a
clopen cover already gives a countably infinite clopen partition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

variable (X : Type*) [TopologicalSpace X]

/-- A partition into countably infinitely many nonempty clopen sets. -/
def HasClopenPartition : Prop :=
  ∃ U : ℕ → Set X, (∀ i, IsClopen (U i)) ∧ (∀ i, (U i).Nonempty) ∧
    Pairwise (Disjoint on U) ∧ ⋃ i, U i = univ

variable {X}

theorem disjointed_clopen {U : ℕ → Set X} (h : ∀ i, IsClopen (U i)) (i : ℕ) :
    IsClopen (disjointed U i) := by
  rw [disjointed_eq_inter_compl]
  exact (h i).inter ((Set.finite_Iio i).isClopen_biInter fun j _ ↦ (h j).compl)

theorem finite_disjointed (hp : ¬ HasClopenPartition X) {U : ℕ → Set X}
    (h : ∀ i, IsClopen (U i)) (hU : ⋃ i, U i = univ) :
    {i | (disjointed U i).Nonempty}.Finite := by
  by_contra hfin
  let I := {i | (disjointed U i).Nonempty}
  have : Infinite I := (show I.Infinite from hfin).to_subtype
  obtain ⟨e⟩ := (inferInstance : Nonempty (ℕ ≃ I))
  refine hp ⟨fun i ↦ disjointed U (e i).val, fun i ↦ disjointed_clopen h _,
    fun i ↦ (e i).property, fun i j hij ↦ disjoint_disjointed U
      (fun he ↦ hij (e.injective (Subtype.ext he))), ?_⟩
  apply Set.eq_univ_of_forall
  intro x
  have hx : x ∈ ⋃ i, disjointed U i := by rw [iUnion_disjointed, hU]; trivial
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := e.surjective ⟨i, x, hi⟩
  exact mem_iUnion.mpr ⟨n, by rw [hn]; exact hi⟩

/-- The finite-subcover property also holds inside a clopen set. -/
theorem finite_clopen_cover [LindelofSpace X] (hp : ¬ HasClopenPartition X)
    {U : Set X} (hu : IsClopen U) {ι : Type*} (V : ι → Set X) (hv : ∀ i, IsClopen (V i))
    (hs : U ⊆ ⋃ i, V i) : ∃ t : Finset ι, U ⊆ ⋃ i ∈ t, V i := by
  classical
  cases isEmpty_or_nonempty ι with
  | inl h =>
    refine ⟨∅, ?_⟩
    simpa using hs
  | inr h =>
    obtain ⟨f, hf⟩ := hu.isClosed.isLindelof.indexed_countable_subcover V
      (fun i ↦ (hv i).isOpen) hs
    let W := fun n ↦ Uᶜ ∪ V (f n)
    have hw (n) : IsClopen (W n) := hu.compl.union (hv _)
    have he : ⋃ n, W n = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ U
      · obtain ⟨n, hn⟩ := mem_iUnion.mp (hf hx)
        exact mem_iUnion.mpr ⟨n, .inr hn⟩
      · exact mem_iUnion.mpr ⟨0, .inl hx⟩
    have ht := finite_disjointed hp hw he
    refine ⟨ht.toFinset.image f, fun x hx ↦ ?_⟩
    have hx' : x ∈ ⋃ n, disjointed W n := by rw [iUnion_disjointed, he]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx'
    refine mem_iUnion₂.mpr ⟨f n, Finset.mem_image_of_mem f (ht.mem_toFinset.mpr ⟨x, hn⟩), ?_⟩
    exact (show x ∈ Uᶜ ∪ V (f n) from disjointed_subset W n hn).resolve_left (fun h ↦ h hx)

end TopologyByExample.ConnectedCuts
