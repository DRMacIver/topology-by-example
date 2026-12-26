/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceCompact

/-!
# A cover by countably many closed discrete sets

Split the isolated points by column and height. The compact columns together
are countable, while all the tips fit in a single closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Topology TopologicalSpace Space

variable {I : Type} (A : Data I)

/-- All terms with prescribed column and height. -/
def level (n m : ℕ) : Set A.Space := (fun i ↦ term i n) '' {i | A.height i n = m}

/-- Fixed-height terms in a given column form a closed discrete set. -/
theorem level_profile (n m : ℕ) : IsClosed (A.level n m) ∧ IsDiscrete (A.level n m) := by
  refine ⟨closed_of_bounded_columns ?_ ?_ ?_, ?_⟩
  · simp [level]
  · intro k
    refine ⟨m, ?_⟩
    rintro i ⟨j, hj, he⟩
    cases he
    exact le_of_eq hj
  · intro i _
    refine ⟨n + 1, ?_⟩
    rintro k hk ⟨j, _, he⟩
    cases he
    exact Nat.lt_irrefl _ hk
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨_, A.isOpen_term i n, inter_eq_left.mpr
    (singleton_subset_iff.mpr ⟨i, hi, rfl⟩)⟩

/-- Countable labels for the tips, individual bottom points and levels. -/
abbrev Piece := Unit ⊕ (Σ n, Cube n) ⊕ (ℕ × ℕ)

/-- The pieces of a closed discrete cover. -/
def piece : Piece → Set A.Space
  | .inl _ => A.tips
  | .inr (.inl p) => {base p.1 p.2}
  | .inr (.inr p) => A.level p.1 p.2

theorem piece_profile (j : Piece) : IsClosed (A.piece j) ∧ IsDiscrete (A.piece j) := by
  rcases j with u | p | p
  · exact A.tips_profile
  · exact ⟨isClosed_singleton, (finite_singleton _).isDiscrete⟩
  exact A.level_profile _ _

theorem mem_piece (p : A.Space) : ∃ j, p ∈ A.piece j := by
  cases p with
  | base n x => exact ⟨.inr (.inl ⟨n, x⟩), rfl⟩
  | tip i => exact ⟨.inl (), tip_mem_tips⟩
  | term i n => exact ⟨.inr (.inr (n, A.height i n)), i, rfl, rfl⟩

/-- The space is the union of countably many closed discrete subsets. -/
theorem sigma_closed_discrete :
    ∃ D : ℕ → Set A.Space, (∀ k, IsClosed (D k) ∧ IsDiscrete (D k)) ∧ ⋃ k, D k = univ := by
  obtain ⟨e, he⟩ := exists_surjective_nat Piece
  refine ⟨A.piece ∘ e, fun k ↦ A.piece_profile _, eq_univ_of_forall fun p ↦ ?_⟩
  obtain ⟨j, hj⟩ := A.mem_piece p
  obtain ⟨k, rfl⟩ := he j
  exact mem_iUnion.mpr ⟨k, hj⟩

/-- In particular the space is a countable union of discrete subspaces. -/
theorem sigma_discrete :
    ∃ D : ℕ → Set A.Space, (∀ k, IsDiscrete (D k)) ∧ ⋃ k, D k = univ := by
  obtain ⟨D, hd, he⟩ := A.sigma_closed_discrete
  exact ⟨D, fun k ↦ (hd k).2, he⟩

end TopologyByExample.ColumnSequences.Data
