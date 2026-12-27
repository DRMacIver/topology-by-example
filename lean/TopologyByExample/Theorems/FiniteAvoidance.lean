/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Disjoint
import Mathlib.Tactic.TypeStar

/-!
# Countable representatives for finite avoidance

Given any family of finite sets, we can retain only countably many without
changing which finite sets are disjoint from at least one member. If we bound
the size of the test set in advance, finitely many members suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {α ι : Type*}

private theorem finite_avoidance (s : ι → Finset α) (n : ℕ) (T : Set ι) :
    ∃ U ⊆ T, U.Finite ∧ ∀ F : Finset α, F.card ≤ n →
      (∃ i ∈ T, Disjoint F (s i)) → ∃ i ∈ U, Disjoint F (s i) := by
  classical
  induction n generalizing T with
  | zero =>
    rcases T.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
    · exact ⟨∅, Subset.rfl, finite_empty, fun _ _ h ↦ h⟩
    refine ⟨{i}, singleton_subset_iff.mpr hi, finite_singleton _, fun F hF _ ↦ ?_⟩
    rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hF)]
    exact ⟨i, mem_singleton _, by simp⟩
  | succ n ih =>
    rcases T.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
    · exact ⟨∅, Subset.rfl, finite_empty, fun _ _ h ↦ h⟩
    choose U hs hf ha using fun x : α ↦ ih {j ∈ T | x ∉ s j}
    refine ⟨insert i (⋃ x ∈ s i, U x), insert_subset hi ?_,
      ((s i).finite_toSet.biUnion fun x _ ↦ hf x).insert i, ?_⟩
    · exact iUnion₂_subset fun x _ ↦ (hs x).trans (sep_subset _ _)
    rintro F hF ⟨j, hj, hd⟩
    by_cases he : Disjoint F (s i)
    · exact ⟨i, mem_insert _ _, he⟩
    obtain ⟨x, hx, hx'⟩ := Finset.not_disjoint_iff.mp he
    have hn : (F.erase x).card ≤ n :=
      Nat.le_of_succ_le_succ ((Finset.card_erase_add_one hx).trans_le hF)
    obtain ⟨k, hk, hdk⟩ := ha x (F.erase x) hn ⟨j, ⟨hj, Finset.disjoint_left.mp hd hx⟩,
      Disjoint.mono_left (Finset.erase_subset _ _) hd⟩
    refine ⟨k, mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨x, hx', hk⟩), Finset.disjoint_left.mpr ?_⟩
    intro y hy hy'
    by_cases hyx : y = x
    · exact (hs x hk).2 (hyx ▸ hy')
    exact Finset.disjoint_left.mp hdk (Finset.mem_erase.mpr ⟨hyx, hy⟩) hy'

/-- A countable subfamily preserves avoidance of all finite sets. -/
theorem countable_avoidance (s : ι → Finset α) :
    ∃ S : Set ι, S.Countable ∧ ∀ F : Finset α,
      (∃ i, Disjoint F (s i)) → ∃ i ∈ S, Disjoint F (s i) := by
  choose U _ hf ha using fun n ↦ finite_avoidance s n univ
  refine ⟨⋃ n, U n, countable_iUnion fun n ↦ (hf n).countable, ?_⟩
  rintro F ⟨i, hi⟩
  obtain ⟨j, hj, hd⟩ := ha F.card F le_rfl ⟨i, mem_univ _, hi⟩
  exact ⟨j, mem_iUnion.mpr ⟨_, hj⟩, hd⟩

end TopologyByExample
