/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Ideal
public import TopologyByExample.Theorems.ConnectedCuts.BorelClass
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Order

/-!
# Compactness gives finite tests for every Fσ ideal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

open ConnectedCuts

namespace Ideal

variable {X : Type*}

/-- If no code in a closed family contains a given set, already some
finite part of that set cannot be covered by a member of the family. -/
theorem finite_obstruction {K : Set (X → Bool)} (hk : IsClosed K) {A : Set X}
    (ha : ∀ z ∈ K, ¬ A ⊆ {x | z x = true}) :
    ∃ F ⊆ A, F.Finite ∧ ∀ z ∈ K, ¬ F ⊆ {x | z x = true} := by
  let U (x : A) := {z : X → Bool | z x.val ≠ true}
  have ho (x : A) : IsOpen (U x) := by
    have he : Continuous (fun z : X → Bool ↦ z x.val) := continuous_apply _
    exact (isOpen_discrete ({true}ᶜ : Set Bool)).preimage he
  have hcover : K ⊆ ⋃ x, U x := by
    intro z hz
    by_contra h
    exact ha z hz fun x hx ↦ by
      by_contra hn
      exact h (mem_iUnion.mpr ⟨⟨x, hx⟩, hn⟩)
  obtain ⟨T, ht⟩ := hk.isCompact.elim_finite_subcover U ho hcover
  refine ⟨Subtype.val '' (T : Set A), image_subset_iff.mpr (fun x _ ↦ x.property),
    T.finite_toSet.image _, ?_⟩
  intro z hz hs
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp (ht hz)
  exact h (hs (mem_image_of_mem _ hx))

/-- A P-ideal whose codes form an Fσ set in the binary cube. -/
def ofFSigma (I : Set (Set X))
    (lower : ∀ ⦃A B⦄, A ⊆ B → B ∈ I → A ∈ I)
    (union : ∀ ⦃A B⦄, A ∈ I → B ∈ I → A ∪ B ∈ I)
    (finite : ∀ ⦃A : Set X⦄, A.Finite → A ∈ I)
    (bound : ∀ D : ℕ → Set X, (∀ n, D n ∈ I) → ∃ J ∈ I, ∀ n, (D n \ J).Finite)
    (h : IsFSigmaSet {z : X → Bool | {x | z x = true} ∈ I}) : Ideal X where
  small A := A ∈ I
  lower := lower
  union := union
  finite := finite
  bound := bound
  tests := by
    classical
    obtain ⟨K, hk, he⟩ := h
    refine ⟨fun n F ↦ ∀ z ∈ K n, ¬ F ⊆ {x | z x = true}, fun A ↦ ?_⟩
    constructor
    · intro hA n
      apply finite_obstruction (hk n)
      intro z hz hs
      have hI : z ∈ {z : X → Bool | {x | z x = true} ∈ I} := by
        rw [he]
        exact mem_iUnion.mpr ⟨n, hz⟩
      exact hA (lower hs hI)
    · intro hall hA
      let z (x : X) : Bool := decide (x ∈ A)
      have hm : {x | z x = true} = A := by ext; simp [z]
      have hz : z ∈ {z : X → Bool | {x | z x = true} ∈ I} :=
        show {x | z x = true} ∈ I from hm.symm ▸ hA
      rw [he] at hz
      obtain ⟨n, hn⟩ := mem_iUnion.mp hz
      obtain ⟨F, hf, _, ht⟩ := hall n
      exact ht z hn (hm.symm ▸ hf)

end Ideal

end TopologyByExample.WeightedRemoval
