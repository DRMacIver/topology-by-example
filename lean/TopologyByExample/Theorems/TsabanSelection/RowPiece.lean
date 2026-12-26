/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.RowTree

/-!
# Compact sets with sparse descending row labels

All occupied positions in a row have decreasing labels. A finite set of occupied positions
of size n + 1 has its last position at least f(n). Both conditions use only finite tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ScaleSets.Rows

open CardinalCharacteristics

/-- The two finite tests on a pattern of occupied positions. -/
def valid (a : BoundingIndex) (f : ℕ → ℕ) (F : Finset ℕ) : Prop :=
  (∀ k ∈ F, ∀ j ∈ F, row j = row k → k < j → label a j < label a k) ∧
  ∀ k ∈ F, (∀ j ∈ F, j ≤ k) → f (F.card - 1) ≤ k

/-- The compact piece determined by a labeling and a prescribed sparsity. -/
def piece (a : BoundingIndex) (f : ℕ → ℕ) : Set (ℕ → Bool) :=
  {x | ∀ F, x ∈ contains F → valid a f F}

variable {a : BoundingIndex} {f : ℕ → ℕ} {x : ℕ → Bool}

/-- Compactness follows from the clopen finite tests. -/
theorem isCompact_piece (a : BoundingIndex) (f : ℕ → ℕ) : IsCompact (piece a f) := by
  have he : piece a f = ⋂ F ∈ {F | ¬valid a f F}, (contains F)ᶜ := by
    ext x
    simp only [piece, mem_ofPred_eq, mem_iInter, mem_compl_iff]
    exact forall_congr' fun _ ↦ not_imp_not.symm
  rw [he]
  exact (isClosed_biInter fun F _ ↦ (isClopen_contains F).isOpen.isClosed_compl).isCompact

/-- The least label occurring in a row marks the last occupied position of that row. -/
theorem piece_subset_finiteRows (a : BoundingIndex) (f : ℕ → ℕ) :
    piece a f ⊆ finiteRows := by
  intro x hx i
  let S := {k | row k = i ∧ x k = true}
  change S.Finite
  rcases S.eq_empty_or_nonempty with hs | hs
  · exact hs ▸ finite_empty
  obtain ⟨_, ⟨k, hk, rfl⟩, hmin⟩ := wellFounded_lt.has_min _ (hs.image (label a))
  apply finite_iff_bddAbove.mpr
  refine ⟨k, fun j hj ↦ le_of_not_gt fun hkj ↦ ?_⟩
  have hm : x ∈ contains {k, j} := by
    intro l hl
    rcases Finset.mem_insert.mp hl with rfl | h
    · exact hk.2
    · exact (Finset.mem_singleton.mp h).symm ▸ hj.2
  exact hmin _ (mem_image_of_mem _ hj)
    ((hx _ hm).1 k (Finset.mem_insert_self ..) j (Finset.mem_insert_of_mem
      (Finset.mem_singleton_self _)) (hj.1.trans hk.1.symm) hkj)

/-- A prescribed prefix is sparse whenever the scale function exceeds its length. -/
theorem sparse_prefix (hf : StrictMono f) (hx : x ∈ piece a f) {n m : ℕ} (hm : m ≤ f n) :
    ((Finset.range m).filter fun k ↦ x k = true).card ≤ n := by
  let F := (Finset.range m).filter fun k ↦ x k = true
  by_contra! he
  change n < F.card at he
  have hn : F.Nonempty := Finset.card_pos.mp (Nat.zero_lt_of_lt he)
  have hxF : x ∈ contains F := fun _ hk ↦ (Finset.mem_filter.mp hk).2
  have hmax := F.max'_mem hn
  have hb := (hx F hxF).2 _ hmax (fun _ hk ↦ Finset.le_max' _ _ hk)
  have hlt := Finset.mem_range.mp (Finset.mem_filter.mp hmax).1
  exact hlt.not_ge (hm.trans ((hf.monotone (by omega)).trans hb))

end TopologyByExample.ScaleSets.Rows
