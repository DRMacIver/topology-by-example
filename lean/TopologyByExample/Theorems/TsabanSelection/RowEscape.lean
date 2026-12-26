/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.RowPiece
public import TopologyByExample.Theorems.TsabanSelection.RowBlock

/-!
# Escaping a countable union of compact sets

Arrange finite blocks successively along the rows, with the starting position of each
block beyond all earlier occupied positions. The union satisfies the global sparsity
condition and misses all the prescribed compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ScaleSets.Rows

open CardinalCharacteristics

variable {K : ℕ → Set (ℕ → Bool)} {f : BoundingIndex → ℕ → ℕ}

private theorem separated_blocks (hc : ∀ i, IsCompact (K i)) (hs : ∀ i, K i ⊆ finiteRows)
    (f : BoundingIndex → ℕ → ℕ) :
    ∃ (a : BoundingIndex) (N : ℕ → ℕ) (F : ℕ → Finset ℕ),
      (∀ i, Block a (f a) i (N i) (F i)) ∧ (∀ i, ¬allowed K i (F i)) ∧
      ∀ i j, i < j → ∀ k ∈ F i, k < N j := by
  obtain ⟨a, h⟩ := exists_blocks hc hs f
  choose B hb he using h
  let N : ℕ → ℕ := Nat.rec 0 fun i n ↦ max n ((B i n).sup id + 1)
  have hm : Monotone N := monotone_nat_of_le_succ fun _ ↦ le_max_left _ _
  refine ⟨a, N, fun i ↦ B i (N i), fun i ↦ hb i _, fun i ↦ he i _, ?_⟩
  intro i j hij k hk
  have hle : k ≤ (B i (N i)).sup id := Finset.le_sup (f := id) hk
  exact lt_of_lt_of_le (lt_of_le_of_lt hle (Nat.lt_succ_self _))
    ((le_max_right _ _).trans (hm (Nat.succ_le_of_lt hij)))

private theorem bound_earlier {N : ℕ → ℕ} {F : ℕ → Finset ℕ} {a : BoundingIndex}
    (hb : ∀ i, Block a (f a) i (N i) (F i))
    (hsep : ∀ i j, i < j → ∀ k ∈ F i, k < N j) {D : Finset ℕ}
    (hd : ∀ k ∈ D, k ∈ F (row k)) {k : ℕ} (hk : k ∈ D) (hle : ∀ j ∈ D, j ≤ k) :
    D.card - 1 ≤ N (row k) + ((F (row k)).filter (· < k)).card := by
  have hsub : D.erase k ⊆ Finset.range (N (row k)) ∪ (F (row k)).filter (· < k) := by
    intro j hj
    obtain ⟨hne, hj⟩ := Finset.mem_erase.mp hj
    rcases lt_trichotomy (row j) (row k) with h | h | h
    · exact Finset.mem_union_left _ (Finset.mem_range.mpr (hsep _ _ h _ (hd j hj)))
    · exact Finset.mem_union_right _ (Finset.mem_filter.mpr
        ⟨h ▸ hd j hj, (hle j hj).lt_of_ne hne⟩)
    · exact False.elim ((hle j hj).not_gt
        ((hsep _ _ h _ (hd k hk)).trans_le ((hb _).start _ (hd j hj))))
  have h := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
  rwa [Finset.card_erase_of_mem hk, Finset.card_range] at h

/-- No countable family of compact subsets of the finite-row space covers all pieces. -/
theorem exists_missed_point (hc : ∀ i, IsCompact (K i)) (hs : ∀ i, K i ⊆ finiteRows)
    (hf : ∀ a, StrictMono (f a)) :
    ∃ a x, x ∈ piece a (f a) ∧ x ∉ ⋃ i, K i := by
  obtain ⟨a, N, F, hb, he, hsep⟩ := separated_blocks hc hs f
  let x (k : ℕ) := decide (k ∈ F (row k))
  have hm (k) : x k = true ↔ k ∈ F (row k) := decide_eq_true_iff
  refine ⟨a, x, ?_, ?_⟩
  · intro D hd
    have hD (k) (hk : k ∈ D) : k ∈ F (row k) := (hm k).mp (hd k hk)
    refine ⟨fun k hk j hj hrow hjk ↦ ?_, fun k hk hle ↦ ?_⟩
    · exact (hb _).decreasing k (hD k hk) j (hrow ▸ hD j hj) hjk
    · exact ((hf a).monotone (bound_earlier hb hsep hD hk hle)).trans
        ((hb _).sparse _ (hD k hk))
  · intro hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    apply he i
    refine ⟨(hb i).tag, x, hi, ?_⟩
    intro k hk
    exact (hm k).mpr (by rw [(hb i).tag k hk]; exact hk)

end TopologyByExample.ScaleSets.Rows
