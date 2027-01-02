/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sparse.Thin
public import TopologyByExample.Theorems.Transversal.Sparse.Select
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.SparseTwin009

/-!
# One stage of the almost disjoint family construction

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix

open Filter
open Cardinal hiding univ
open CardinalCharacteristics

/-- Either request maximality on a test set, or an obstruction on
a sequence of sets. -/
abbrev Request := Set D ⊕ (ℕ → Set D)

/-- At each stage one of the two entries can be empty. -/
structure Step where
  /-- The new member of the almost disjoint family, if any. -/
  member : Set D
  /-- The thinning to protect, if any. -/
  cells : ℕ → Set D
  /-- Each point occurs at most once in the thinning. -/
  disjoint : Pairwise (Disjoint on cells)
  /-- The two decisions agree even at a single stage. -/
  compatible : Few cells member

variable {I : Type}

/-- The initial rows and the earlier additions. -/
def generators (old : I → Step) : ℕ ⊕ I → Set D :=
  Sum.elim row fun i ↦ (old i).member

/-- Each cell is inside one of the old generators. -/
def Covered (old : I → Step) (s : ℕ → Set D) : Prop :=
  ∀ n, ∃ j, s n ⊆ generators old j

/-- The requests to satisfy at the current stage. -/
def Works (old : I → Step) (d : Request) (z : Step) : Prop :=
  (∀ j, (z.member ∩ generators old j).Finite) ∧
  (∀ i, Covered old (old i).cells → Few (old i).cells z.member) ∧
  match d with
  | .inl Y => Y.Infinite → (∀ j, (Y ∩ generators old j).Finite) → (Y ∩ z.member).Infinite
  | .inr s => (∀ n, (s n).Infinite) →
      (∀ j, ∀ᶠ n in atTop, (s n ∩ generators old j).Finite) →
      (∀ n, z.cells n ⊆ s n ∧ (z.cells n).Infinite) ∧
      ∀ j, Few z.cells (generators old j)

private theorem few_empty (t : ℕ → Set D) : Few t ∅ :=
  few_of_disjoint (Eventually.of_forall fun _ ↦ disjoint_empty _)

private def positive (A : Set D) : Step :=
  ⟨A, fun _ ↦ ∅, fun _ _ _ ↦ disjoint_empty _,
    few_of_disjoint (Eventually.of_forall fun _ ↦ empty_disjoint _)⟩

/-- Either meet a new infinite set, or thin rows so that each of
fewer than 𝔟 old generators meets at most one of them per late block. -/
theorem choose_step (hi : #I < boundingNumber) (old : I → Step) (d : Request) :
    ∃ z, Works old d z := by
  classical
  have hn (j) : (∅ ∩ generators old j : Set D).Finite := finite_empty.inter_of_left _
  rcases d with Y | s
  · by_cases h : Y.Infinite ∧ ∀ j, (Y ∩ generators old j).Finite
    · let K := {i | Covered old (old i).cells}
      have hc : #K < boundingNumber := (mk_set_le _).trans_lt hi
      have hf (i : K) (n) : ((old i.val).cells n ∩ Y).Finite := by
        obtain ⟨j, hj⟩ := i.property n
        rw [inter_comm]
        exact (h.2 j).subset (inter_subset_inter Subset.rfl hj)
      obtain ⟨A, ha, he, hm⟩ := thin_set hc (fun i ↦ (old i.val).cells)
        (fun i ↦ (old i.val).disjoint) h.1 hf
      exact ⟨positive A, fun j ↦ (h.2 j).subset (inter_subset_inter ha Subset.rfl),
        fun i hu ↦ hm ⟨i, hu⟩, fun _ _ ↦ he.mono (subset_inter ha Subset.rfl)⟩
    exact ⟨positive ∅, hn, fun _ _ ↦ few_empty _, fun hi hf ↦ (h ⟨hi, hf⟩).elim⟩
  by_cases h : (∀ n, (s n).Infinite) ∧
      ∀ j, ∀ᶠ n in atTop, (s n ∩ generators old j).Finite
  · have hc : #(ℕ ⊕ I) < boundingNumber := by
      rw [mk_sum, lift_id, lift_id, mk_nat]
      exact add_lt_of_lt aleph0_lt_boundingNumber.le aleph0_lt_boundingNumber hi
    obtain ⟨t, hd, ht, he⟩ := thin_rows hc (generators old) h.1 h.2
    exact ⟨⟨∅, t, hd, few_empty _⟩, hn, fun _ _ ↦ few_empty _, fun _ _ ↦ ⟨ht, he⟩⟩
  exact ⟨positive ∅, hn, fun _ _ ↦ few_empty _, fun hi hf ↦ (h ⟨hi, hf⟩).elim⟩

end TopologyByExample.Alpha.Transversal.Sparse
