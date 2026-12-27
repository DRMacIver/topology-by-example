/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Neighborhoods

/-!
# Closed rows and removable pairs

Each row is closed. Its old endpoints are discrete and its young endpoints
have just their common root as a limit. Deleting one matched pair leaves
a closed set. This provides elementary separations on every finite collection
of rows, even when both points to be separated lie in the same row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

/-- One two-point class of the matching. -/
def pair (n : ℕ) (i : Index) : Set Source := {old n i, young n i}

/-- All endpoints in one row, together with the root. -/
def row (n : ℕ) : Set Source := range (old n) ∪ insert (root n) (range (young n))

variable {n m : ℕ} {i j : Index} {x : Source}

theorem old_mem_pair (n : ℕ) (i : Index) : old n i ∈ pair n i := .inl rfl

theorem young_mem_pair (n : ℕ) (i : Index) : young n i ∈ pair n i := .inr rfl

theorem root_notMem_pair (m n : ℕ) (i : Index) : root m ∉ pair n i :=
  fun h ↦ h.elim (fun g ↦ old_ne_root n m i g.symm) (fun g ↦ young_ne_root n m i g.symm)

theorem pair_unique (hi : x ∈ pair n i) (hj : x ∈ pair m j) : n = m ∧ i = j := by
  rcases hi with (hi | hi) <;> rcases hj with (hj | hj)
  · exact old_inj (hi.symm.trans hj)
  · exact (old_ne_young _ _ _ _ (hi.symm.trans hj)).elim
  · exact (old_ne_young _ _ _ _ (hj.symm.trans hi)).elim
  · exact young_inj (hi.symm.trans hj)

theorem mem_row : x ∈ row n ↔ x = root n ∨ ∃ i, x ∈ pair n i := by
  constructor
  · rintro (⟨i, rfl⟩ | h | ⟨i, rfl⟩)
    · exact .inr ⟨i, old_mem_pair _ _⟩
    · exact .inl h
    · exact .inr ⟨i, young_mem_pair _ _⟩
  · rintro (rfl | ⟨i, h⟩)
    · exact .inr (.inl rfl)
    · rcases h with h | h
      · exact .inl ⟨i, h.symm⟩
      · exact .inr (.inr ⟨i, h.symm⟩)

theorem pair_subset_row (n : ℕ) (i : Index) : pair n i ⊆ row n :=
  fun _ hx ↦ mem_row.mpr (.inr ⟨i, hx⟩)

theorem row_unique (hn : x ∈ row n) (hm : x ∈ row m) : n = m := by
  rcases mem_row.mp hn with h | ⟨i, hi⟩ <;> rcases mem_row.mp hm with g | ⟨j, hj⟩
  · exact Nat.succ.inj (congrArg Prod.fst (h.symm.trans g))
  · exact (root_notMem_pair n m j (h ▸ hj)).elim
  · exact (root_notMem_pair m n i (g ▸ hi)).elim
  · exact (pair_unique hi hj).1

theorem pair_closed (n : ℕ) (i : Index) : IsClosed (pair n i) :=
  (Set.finite_singleton _ |>.insert _).isClosed

private theorem young_closed (n : ℕ) : IsClosed (insert (root n) (range (young n))) := by
  have h : insert (root n) (range (young n)) =
      ⋃ b : Bool, insert (root n) (range fun m ↦ young n (b, m)) := by
    ext x
    constructor
    · rintro (rfl | ⟨⟨b, m⟩, rfl⟩)
      · exact mem_iUnion.mpr ⟨false, .inl rfl⟩
      · exact mem_iUnion.mpr ⟨b, .inr ⟨m, rfl⟩⟩
    · intro hx
      obtain ⟨b, hb⟩ := mem_iUnion.mp hx
      rcases hb with h | ⟨m, h⟩
      · exact .inl h
      · exact .inr ⟨(b, m), h⟩
  rw [h]
  exact isClosed_iUnion_of_finite fun b ↦ (young_tendsto n b).isCompact_insert_range.isClosed

theorem row_closed (n : ℕ) : IsClosed (row n) :=
  (old_embedding n).isClosed_range.union (young_closed n)

theorem row_sdiff_pair_closed (n : ℕ) (i : Index) : IsClosed (row n \ pair n i) := by
  rw [row, union_sdiff_distrib]
  apply IsClosed.union
  · exact isClosed_of_subset_discrete_closed sdiff_subset
      (old_embedding n).isEmbedding.isInducing.isDiscrete_range (old_embedding n).isClosed_range
  have h : insert (root n) (range (young n)) \ pair n i =
      insert (root n) (range (young n)) \ cap n i := by
    ext x
    simp only [mem_sdiff]
    refine and_congr_right fun hx ↦ ?_
    rcases hx with h | ⟨j, rfl⟩
    · subst x
      exact iff_of_true (root_notMem_pair _ _ _) (root_notMem_cap _ _ _)
    · apply not_congr
      constructor
      · intro h
        rw [(pair_unique (young_mem_pair n j) h).2]
        exact young_mem _ _
      · intro h
        rw [cap_unique (young_mem n j) h]
        exact young_mem_pair _ _
  rw [h]
  exact (young_closed n).sdiff (cap_open n i)

end TopologyByExample.ConnectedCuts.Fan
