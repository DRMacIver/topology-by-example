/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMultiplicity

/-!
# A countable diagonal argument for upward closed families

If countably many upward closed properties cover all infinite subsets
of an infinite set, then on a smaller infinite set we can ensure a
single property by adding a fixed finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Overlap

private structure Condition (L : Set ℕ) where
  stem : Set ℕ
  reservoir : Set ℕ
  fin : stem.Finite
  inf : reservoir.Infinite
  sub : stem ∪ reservoir ⊆ L

private def Condition.upper {L} (c : Condition L) := c.stem ∪ c.reservoir

/-- Fix a witness from a countable list of alternatives while retaining
all infinite subsets of a smaller reservoir. -/
theorem fix_witness {ι : Type*} [Countable ι] {L : Set ℕ} (hl : L.Infinite)
    (P : ι → Set ℕ → Prop) (hp : ∀ i, Monotone (P i))
    (h : ∀ J ⊆ L, J.Infinite → ∃ i, P i J) :
    ∃ i E, E ⊆ L ∧ E.Finite ∧ ∃ M ⊆ L, M.Infinite ∧ ∀ J ⊆ M, J.Infinite → P i (E ∪ J) := by
  by_contra hn
  push Not at hn
  obtain ⟨i, -⟩ := h L Subset.rfl hl
  have : Nonempty ι := ⟨i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have step (n : ℕ) (c : Condition L) :
      ∃ d : Condition L, c.stem ⊆ d.stem ∧ d.upper ⊆ c.upper ∧
        (∃ x ∈ d.stem, n < x) ∧ ¬ P (e n) d.upper := by
    obtain ⟨J, hj, hJ, hh⟩ := hn (e n) c.stem (subset_union_left.trans c.sub) c.fin
      c.reservoir (subset_union_right.trans c.sub) c.inf
    obtain ⟨x, hx, hnx⟩ := hJ.exists_gt n
    have hm : insert x c.stem ∪ J ⊆ c.stem ∪ J :=
      union_subset (insert_subset (Or.inr hx) subset_union_left) subset_union_right
    have hs : insert x c.stem ∪ J ⊆ c.upper := hm.trans (union_subset_union Subset.rfl hj)
    exact ⟨⟨insert x c.stem, J, c.fin.insert x, hJ, hs.trans c.sub⟩,
      subset_insert _ _, hs, ⟨x, mem_insert _ _, hnx⟩, fun h ↦ hh (hp (e n) hm h)⟩
  choose f hf hg hx ha using step
  let c (n : ℕ) := Nat.rec (motive := fun _ ↦ Condition L)
    ⟨∅, L, finite_empty, hl, union_subset (empty_subset _) Subset.rfl⟩ f n
  have hm : Monotone (fun n ↦ (c n).stem) := monotone_nat_of_le_succ fun n ↦ hf n (c n)
  have hm' : Antitone (fun n ↦ (c n).upper) := antitone_nat_of_succ_le fun n ↦ hg n (c n)
  let J := ⋃ n, (c n).stem
  have hs (n) : J ⊆ (c n).upper := by
    refine iUnion_subset fun k ↦ ?_
    rcases le_total k n with hk | hk
    · exact (hm hk).trans subset_union_left
    exact subset_union_left.trans (hm' hk)
  have hi : J.Infinite := by
    refine infinite_of_forall_exists_gt fun n ↦ ?_
    obtain ⟨x, h, h'⟩ := hx n (c n)
    exact ⟨x, mem_iUnion.mpr ⟨n + 1, h⟩, h'⟩
  obtain ⟨a, h⟩ := h J ((hs 0).trans (c 0).sub) hi
  obtain ⟨n, rfl⟩ := he a
  exact ha n (c n) (hp _ (hs (n + 1)) h)

end TopologyByExample.Alpha.Overlap
