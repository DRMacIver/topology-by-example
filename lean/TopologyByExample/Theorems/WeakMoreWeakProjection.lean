/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakMoreProjection
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Weak infinite-dimensionality from countable projections

Separate all pairs of one sequence using a common countable set of
coordinates, then pull partitions back along the projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Dimension

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
  [LindelofSpace (Space b)]

theorem pair_reflects {A B : Set (Space b)} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) :
    ∃ S : Set I, S.Countable ∧ ∀ J : Set I, S ⊆ J →
      Disjoint (closure (portion J '' A)) (closure (portion J '' B)) := by
  have h (x : Space b) :
      ∃ V : Set (Space b), ∃ F, IsOpen V ∧ x ∈ V ∧ F.Finite ∧ determined V F ∧
        (Disjoint V A ∨ Disjoint V B) := by
    by_cases hx : x ∈ A
    · obtain ⟨V, F, ho, hm, hs, hf, ht⟩ :=
        local_test (x := x) (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hx))
      exact ⟨V, F, ho, hm, hf, ht, .inr (disjoint_left.mpr hs)⟩
    obtain ⟨V, F, ho, hm, hs, hf, ht⟩ := local_test (x := x) (ha.isOpen_compl.mem_nhds hx)
    exact ⟨V, F, ho, hm, hf, ht, .inl (disjoint_left.mpr hs)⟩
  choose V F ho hm hf ht he using h
  obtain ⟨D, hD, hc⟩ := isLindelof_univ.elim_countable_subcover V ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩
  refine ⟨⋃ x ∈ D, F x, hD.biUnion (fun x _ ↦ (hf x).countable), fun J hj ↦ ?_⟩
  apply disjoint_left.mpr
  intro y hy hz
  obtain ⟨x, rfl⟩ := portion_onto J y
  obtain ⟨z, hz', hx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
  have hs : F z ⊆ J := fun i hi ↦ hj (mem_iUnion₂.mpr ⟨z, hz', hi⟩)
  exact (he z).elim (fun h ↦ reflected (ho z) (ht z) hs h hx hy)
    (fun h ↦ reflected (ho z) (ht z) hs h hx hz)

theorem weak_of_countable_parts
    (h : ∀ J : Set I, J.Countable → WeaklyInfiniteDimensionalSpace (Part b J)) :
    WeaklyInfiniteDimensionalSpace (Space b) := by
  constructor
  intro A B hab
  choose S hc hs using fun n ↦ pair_reflects (hab n).1 (hab n).2.1 (hab n).2.2
  let J := ⋃ n, S n
  let f := portion (b := b) J
  have hf : Continuous f := portion_continuous _
  obtain ⟨T, ht, he⟩ := (h J (countable_iUnion hc)).out (fun n ↦ closure (f '' A n))
    (fun n ↦ closure (f '' B n)) fun n ↦
      ⟨isClosed_closure, isClosed_closure, hs n J (subset_iUnion S n)⟩
  refine ⟨fun n ↦ f ⁻¹' T n, fun n ↦ ?_, ?_⟩
  · obtain ⟨hT, P, Q, hp, hq, hpq, hap, hbq, htq⟩ := ht n
    refine ⟨hT.preimage hf, _, _, hp.preimage hf, hq.preimage hf, hpq.preimage f,
      (fun _ hx ↦ hap (subset_closure (mem_image_of_mem _ hx))),
      (fun _ hx ↦ hbq (subset_closure (mem_image_of_mem _ hx))), ?_⟩
    rw [← preimage_union, htq, preimage_compl]
  rw [← preimage_iInter, he, preimage_empty]

end Dimension

end TopologyByExample.WeakProduct
