/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.ChainNorm

/-!
# Uniform tail estimates in the chain norm

On a chain every bounded-energy family has small tails. This property
passes to finite unions. The estimate comes from extending a finite
chain whose energy is close to the supremum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Banach.ChainSpace

variable {I : Type*} [PartialOrder I] {x : ChainSpace I} {S T : Set I}

/-- Finite chains in the set have uniformly small energy after removal of
a suitable finite set of coordinates. -/
def SmallTails (x : ChainSpace I) (S : Set I) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ s : Finset I, ∀ t : Finset I, IsChain (· ≤ ·) (t : Set I) →
    (t : Set I) ⊆ S → Disjoint s t → ∑ i ∈ t, x i ^ 2 < ε

/-- A near-maximizing finite chain leaves little energy for a disjoint
chain that can be adjoined to it. -/
theorem exists_chain_small_extension (x : ChainSpace I) (S : Set I) {ε : ℝ} (hε : 0 < ε) :
    ∃ s : Finset I, IsChain (· ≤ ·) (s : Set I) ∧ (s : Set I) ⊆ S ∧
      ∀ t : Finset I, IsChain (· ≤ ·) (t : Set I) → (t : Set I) ⊆ S → Disjoint s t →
        (∀ i ∈ s, ∀ j ∈ t, i ≤ j ∨ j ≤ i) → ∑ i ∈ t, x i ^ 2 < ε := by
  classical
  let A : Set ℝ := {r | ∃ s : Finset I, IsChain (· ≤ ·) (s : Set I) ∧
    (s : Set I) ⊆ S ∧ ∑ i ∈ s, x i ^ 2 = r}
  have hn : A.Nonempty := ⟨_, ∅, by simp, by simp, rfl⟩
  have hb : BddAbove A := by
    refine ⟨‖x‖ ^ 2, ?_⟩
    rintro _ ⟨s, hs, -, rfl⟩
    exact sum_sq_le x hs
  obtain ⟨_, ⟨s, hs, hsS, rfl⟩, h⟩ := exists_lt_of_lt_csSup hn (sub_lt_self (sSup A) hε)
  refine ⟨s, hs, hsS, fun t ht htS hd hc ↦ ?_⟩
  have hu : IsChain (· ≤ ·) ((s ∪ t : Finset I) : Set I) := by
    rw [Finset.coe_union]
    rintro i (hi | hi) j (hj | hj) hij
    · exact hs hi hj hij
    · exact hc i hi j hj
    · exact (hc j hj i hi).symm
    · exact ht hi hj hij
  have he : ∑ i ∈ s ∪ t, x i ^ 2 ≤ sSup A := le_csSup hb
    ⟨s ∪ t, hu, by rw [Finset.coe_union]; exact union_subset hsS htS, rfl⟩
  rw [Finset.sum_union hd] at he
  linarith

/-- Every chain has small tails. -/
theorem smallTails_of_isChain (x : ChainSpace I) (h : IsChain (· ≤ ·) S) :
    SmallTails x S := by
  intro ε hε
  obtain ⟨s, -, hs, he⟩ := exists_chain_small_extension x S hε
  exact ⟨s, fun t ht htS hd ↦ he t ht htS hd fun _ hi _ hj ↦ h.total (hs hi) (htS hj)⟩

/-- Restricting to a subset preserves the uniform tail estimate. -/
theorem SmallTails.mono (h : SmallTails x S) (hT : T ⊆ S) : SmallTails x T := by
  intro ε hε
  obtain ⟨s, hs⟩ := h _ hε
  exact ⟨s, fun t ht htT ↦ hs t ht (htT.trans hT)⟩

/-- The union of two sets with small tails has small tails. -/
theorem SmallTails.union (hS : SmallTails x S) (hT : SmallTails x T) : SmallTails x (S ∪ T) := by
  classical
  intro ε hε
  obtain ⟨s, hs⟩ := hS _ (half_pos hε)
  obtain ⟨t, ht⟩ := hT _ (half_pos hε)
  refine ⟨s ∪ t, fun u hu hu' hd ↦ ?_⟩
  rw [Finset.disjoint_union_left] at hd
  have h₁ := hs (u.filter (· ∈ S)) (IsChain.mono (Finset.filter_subset _ _) hu)
    (fun _ hi ↦ (Finset.mem_filter.mp hi).2) (hd.1.mono_right (Finset.filter_subset ..))
  have h₂ := ht (u.filter (· ∉ S)) (IsChain.mono (Finset.filter_subset _ _) hu)
    (fun _ hi ↦ (hu' (Finset.mem_filter.mp hi).1).resolve_left (Finset.mem_filter.mp hi).2)
    (hd.2.mono_right (Finset.filter_subset ..))
  rw [← Finset.sum_filter_add_sum_filter_not u (· ∈ S)]
  exact (add_lt_add h₁ h₂).trans_eq (add_halves _)

/-- Uniformly small tails are preserved by finite unions. -/
theorem smallTails_biUnion {J : Type*} (s : Finset J) (A : J → Set I)
    (h : ∀ j ∈ s, SmallTails x (A j)) : SmallTails x (⋃ j ∈ s, A j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using smallTails_of_isChain x (S := ∅) IsChain.empty
  | @insert j s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact (h j (by simp)).union (ih fun i hi ↦ h i (by simp [hi]))

end TopologyByExample.Banach.ChainSpace
