/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchingFence
public import TopologyByExample.Theorems.Networks

/-!
# A σ-locally finite k-network for the branching fence

Each layer contains a tail, the singleton of the tip and all singletons
outside that tail. A compact set missing the tip is finite. One containing
the tip is covered, inside any open neighbourhood, by a tail and finitely
many singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.BranchingFence

open Space

theorem finite_basic_of_ne_tip {x : Space} (h : x ≠ tip) (k : ℕ) : (basic x k).Finite := by
  cases x with
  | edge n => exact finite_singleton _
  | vertex n w => exact finite_block n w
  | endpoint => exact (h rfl).elim

/-- A compact set missing the tip has a finite cover by finite neighbourhoods. -/
theorem finite_of_tip_notMem {K : Set Space} (hk : IsCompact K) (ht : tip ∉ K) :
    K.Finite := by
  obtain ⟨F, hs, hf, hc⟩ := hk.elim_finite_subcover_image (b := K) (c := fun x ↦ basic x 0)
    (fun x _ ↦ isOpen_basic x 0) (fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_basic x 0⟩)
  exact (hf.biUnion fun x hx ↦ finite_basic_of_ne_tip (show x ≠ tip from
    fun h ↦ ht (h ▸ hs hx)) 0).subset hc

/-- The singletons off a given tail, together with the tail and the tip singleton. -/
def networkLayer (k : ℕ) : Set (Set Space) :=
  insert (tail k) (insert {tip} ((fun x : Space ↦ ({x} : Set Space)) '' (tail k)ᶜ))

theorem locallyFinite_networkLayer (k : ℕ) :
    LocallyFinite (fun s : networkLayer k ↦ (s : Set Space)) := by
  intro x
  have hb : (basic x k \ tail k).Finite := by
    by_cases h : x = tip
    · rw [h]
      simp [tip, basic]
    exact (finite_basic_of_ne_tip h k).subset sdiff_subset
  have hf := ((hb.image (fun y : Space ↦ ({y} : Set Space))).insert {tip}).insert (tail k)
  have hi : Function.Injective (Subtype.val : networkLayer k → Set Space) :=
    Subtype.val_injective
  refine ⟨_, basic_mem_nhds x k, (hf.preimage hi.injOn).subset ?_⟩
  rintro ⟨s, hs⟩ ⟨y, hy, hyx⟩
  rcases hs with h | h | ⟨z, hz, rfl⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  obtain rfl : y = z := hy
  exact Or.inr (Or.inr ⟨y, ⟨hyx, hz⟩, rfl⟩)

theorem singleton_mem_network (x : Space) : {x} ∈ ⋃ k, networkLayer k := by
  cases x with
  | edge n | vertex n _ =>
    exact mem_iUnion.mpr ⟨n + 1, Or.inr (Or.inr ⟨_, Nat.not_succ_le_self n, rfl⟩)⟩
  | endpoint => exact mem_iUnion.mpr ⟨0, Or.inr (Or.inl rfl)⟩

/-- Tails and all the singletons form a k-network. -/
theorem isKNetwork : IsKNetwork (⋃ k, networkLayer k) := by
  intro K hk U ho hku
  have start : ∃ F ⊆ ⋃ k, networkLayer k,
      F.Finite ∧ ⋃₀ F ⊆ U ∧ (K \ ⋃₀ F).Finite := by
    by_cases ht : tip ∈ K
    · obtain ⟨k, h⟩ := ho.2 (hku ht)
      refine ⟨{tail k}, singleton_subset_iff.mpr (mem_iUnion.mpr ⟨k, Or.inl rfl⟩),
        finite_singleton _, ?_⟩
      rw [sUnion_singleton]
      exact ⟨h, finite_sdiff_tail hk k⟩
    refine ⟨∅, empty_subset _, finite_empty, ?_⟩
    rw [sUnion_empty, sdiff_empty]
    exact ⟨empty_subset _, finite_of_tip_notMem hk ht⟩
  obtain ⟨F, hs, hf, hu, hr⟩ := start
  refine ⟨F ∪ (fun x ↦ {x}) '' (K \ ⋃₀ F),
    union_subset hs (image_subset_iff.mpr fun x _ ↦ singleton_mem_network x),
    hf.union (hr.image _), ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ ⋃₀ F
    · exact sUnion_mono subset_union_left h
    exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, ⟨hx, h⟩, rfl⟩, rfl⟩
  apply sUnion_subset
  rintro _ (h | ⟨x, hx, rfl⟩)
  · exact (subset_sUnion_of_mem h).trans hu
  exact singleton_subset_iff.mpr (hku hx.1)

instance sigmaLocallyFiniteKNetwork : SigmaLocallyFiniteKNetwork Space :=
  ⟨networkLayer, isKNetwork, locallyFinite_networkLayer⟩

end TopologyByExample.BranchingFence
