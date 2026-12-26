/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.RowTree

/-!
# Escaping one compact set with a finite row test

Choose a valid pattern of least rank among those that leave room for another position
at the current rank. Appending a position of that rank gives a contradiction unless
the pattern already excludes the compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ScaleSets.Rows

open CardinalCharacteristics

/-- A row block starting after at most N earlier positions. -/
structure Block (a : BoundingIndex) (f : ℕ → ℕ) (i N : ℕ) (F : Finset ℕ) : Prop where
  /-- The row is fixed. -/
  tag : ∀ k ∈ F, row k = i
  /-- All positions are at least the starting point. -/
  start : ∀ k ∈ F, N ≤ k
  /-- Earlier positions are accounted for in the sparsity estimate. -/
  sparse : ∀ k ∈ F, f (N + (F.filter (· < k)).card) ≤ k
  /-- Labels decrease along the block. -/
  decreasing : ∀ k ∈ F, ∀ j ∈ F, k < j → label a j < label a k

variable {a : BoundingIndex} {f : ℕ → ℕ} {i N : ℕ} {F : Finset ℕ}

private theorem Block.append (h : Block a f i N F) {k : ℕ} (hr : row k = i)
    (hn : N ≤ k) (hf : f (N + F.card) ≤ k) (hk : ∀ j ∈ F, j < k)
    (hl : ∀ j ∈ F, label a k < label a j) : Block a f i N (insert k F) := by
  refine ⟨(Finset.forall_mem_insert _ _ _).mpr ⟨hr, h.tag⟩, (Finset.forall_mem_insert _ _ _).mpr
    ⟨hn, h.start⟩, ?_, ?_⟩
  · intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · rwa [Finset.filter_insert, ite_eq_right (lt_irrefl _), Finset.filter_true_of_mem hk]
    · rw [Finset.filter_insert, ite_eq_right (hk j hj).not_gt]
      exact h.sparse j hj
  · intro j hj l hlg hjl
    rcases Finset.mem_insert.mp hj with rfl | hj'
    · rcases Finset.mem_insert.mp hlg with rfl | hl'
      · exact (lt_irrefl _ hjl).elim
      · exact ((hk l hl').not_gt hjl).elim
    rcases Finset.mem_insert.mp hlg with rfl | hl'
    · exact hl j hj'
    · exact h.decreasing j hj' l hl' hjl

/-- One labeling supplies sparse finite blocks avoiding all members of each given
compact subset, for every row and every starting bound. -/
theorem exists_blocks {K : ℕ → Set (ℕ → Bool)} (hc : ∀ i, IsCompact (K i))
    (hs : ∀ i, K i ⊆ finiteRows) (f : BoundingIndex → ℕ → ℕ) :
    ∃ a, ∀ i N, ∃ F, Block a (f a) i N F ∧ ¬allowed K i F := by
  obtain ⟨a, ρ, hr, hl⟩ := realize_ranks (wellFounded_precedes hc hs)
  refine ⟨a, fun i N ↦ ?_⟩
  let S := {F : Finset ℕ | Block a (f a) i N F ∧ ∀ j ∈ F, ρ (i, F) < label a j}
  have hs' : S.Nonempty :=
    ⟨∅, ⟨by simp, by simp, by simp, by simp⟩, by simp⟩
  obtain ⟨_, ⟨F, hF, rfl⟩, hmin⟩ :=
    wellFounded_lt.has_min _ (hs'.image fun F ↦ ρ (i, F))
  refine ⟨F, hF.1, fun ha ↦ ?_⟩
  obtain ⟨k, hk, hi, he⟩ := hl (i, F) i (max (F.sup id + 1) (max N (f a (N + F.card))))
  have hgt (j) (hj : j ∈ F) : j < k := by
    have hle : j ≤ F.sup id := Finset.le_sup (f := id) hj
    exact lt_of_le_of_lt hle (lt_of_lt_of_le (Nat.lt_succ_self _) ((le_max_left _ _).trans hk))
  have hnk : k ∉ F := fun h ↦ lt_irrefl _ (hgt k h)
  have hlt : ρ (i, insert k F) < ρ (i, F) :=
    hr _ _ ⟨rfl, Finset.ssubset_insert hnk, ha⟩
  apply hmin _ (mem_image_of_mem _ (show insert k F ∈ S from ?_)) hlt
  have hp := (le_max_right _ _).trans hk
  refine ⟨hF.1.append hi ((le_max_left _ _).trans hp) ((le_max_right _ _).trans hp)
    hgt (fun j hj ↦ he.trans_lt (hF.2 j hj)), ?_⟩
  intro j hj
  rcases Finset.mem_insert.mp hj with rfl | hj
  · exact hlt.trans_eq he.symm
  · exact hlt.trans (hF.2 _ hj)

end TopologyByExample.ScaleSets.Rows
