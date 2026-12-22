/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceFanBasic
import Mathlib.Logic.Equiv.List

/-!
# Extending the family of generators for the one-point fan

On each available row prescribe a high point and a point in the test set
when possible. Thin the rows to preserve countably many avoidance conditions.
At each step, an omitted set missing the initial segment meets only finitely
many available rows. Passing beyond those rows protects all later choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TraceFan

private theorem thin (L : Set ℕ) (hl : L.Infinite) (P : ℕ → Finset Y)
    (hp : ∀ i, ∀ p ∈ P i, p.1 = i)
    (R : Set ((ℕ → Set Y) × Set Y)) (hr : R.Countable)
    (he : ∀ r ∈ R, Avoids r.1 r.2 ∧ ∀ n, (L ∩ supp (r.1 n)).Finite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ (∀ j, a j ∈ L) ∧
      ∀ r ∈ R, Avoids r.1 (r.2 ∪ ⋃ j, (P (a j) : Set Y)) := by
  let d : (ℕ → Set Y) × Set Y := (fun _ ↦ ∅, ∅)
  let U := insert d R
  have hu : ∀ r ∈ U, Avoids r.1 r.2 ∧ ∀ n, (L ∩ supp (r.1 n)).Finite := by
    intro r hr'
    rcases hr' with rfl | hr'
    · exact ⟨fun _ ↦ ⟨0, disjoint_bot_left⟩,
        fun _ ↦ (finite_empty.image Prod.fst).subset inter_subset_right⟩
    exact he r hr'
  have : Countable U := (hr.insert d).to_subtype
  have : Nonempty U := ⟨⟨d, mem_insert _ _⟩⟩
  obtain ⟨e, hsurj⟩ := exists_surjective_nat (U × Finset Y)
  let r (j : ℕ) := (e j).1.val
  let F (j : ℕ) := (e j).2
  have step (j m : ℕ) : ∃ n k : ℕ, m < k ∧ k ∈ L ∧
      Disjoint ((r j).1 n) ((r j).2 ∪ (F j : Set Y)) ∧
      ∀ i ∈ L, i ≤ m ∨ k ≤ i → Disjoint ((r j).1 n) (P i : Set Y) := by
    obtain ⟨ha, hs⟩ := hu _ (e j).1.property
    obtain ⟨n, hn⟩ := ha (F j ∪ (Finset.range (m + 1)).biUnion P)
    obtain ⟨b, hb⟩ := ((hs n).insert m).bddAbove
    obtain ⟨k, hk, hbk⟩ := hl.exists_gt b
    refine ⟨n, k, (hb (mem_insert _ _)).trans_lt hbk, hk,
      hn.mono_right (union_subset_union_right _ (Finset.coe_subset.mpr Finset.subset_union_left)),
      fun i hi hm ↦ disjoint_left.mpr fun p hpn hpi ↦ ?_⟩
    rcases hm with h | h
    · exact disjoint_left.mp hn hpn (Or.inr (Finset.mem_union.mpr
        (Or.inr (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le h), hpi⟩))))
    have hsi : i ∈ supp ((r j).1 n) := ⟨p, hpn, hp i p hpi⟩
    exact hbk.not_ge (h.trans (hb (mem_insert_of_mem _ ⟨hi, hsi⟩)))
  choose n next hlt hin hd hc using step
  obtain ⟨x, hx⟩ := hl.nonempty
  let a : ℕ → ℕ := Nat.rec x next
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun j ↦ hlt j (a j)
  have hL (j : ℕ) : a j ∈ L := by
    cases j with
    | zero => exact hx
    | succ j => exact hin j (a j)
  refine ⟨a, ha, hL, fun t ht S ↦ ?_⟩
  obtain ⟨j, hj⟩ := hsurj (⟨t, mem_insert_of_mem _ ht⟩, S)
  have ht' : t = r j := congrArg (fun p ↦ p.1.val) hj.symm
  have hS : S = F j := congrArg Prod.snd hj.symm
  rw [ht', hS, union_right_comm]
  refine ⟨n j (a j), disjoint_union_right.mpr ⟨hd j (a j), disjoint_iUnion_right.mpr ?_⟩⟩
  intro i
  apply hc j (a j) (a i) (hL i)
  exact (le_or_gt i j).imp (fun h ↦ ha.monotone h) (fun h ↦ ha.monotone (Nat.succ_le_of_lt h))

/-- Choose a row-finite generator with arbitrarily late high points, meeting
a test set infinitely often when possible, while preserving the specified
countably many avoidance conditions. -/
theorem extend (H : Set ℕ) (hh : H.Infinite) (B : Set Y) (g : ℕ → ℕ)
    (R : Set ((ℕ → Set Y) × Set Y)) (hr : R.Countable)
    (he : ∀ r ∈ R, Avoids r.1 r.2 ∧ ∀ n, (H ∩ supp (r.1 n)).Finite) :
    ∃ A : Set Y, supp A ⊆ H ∧ (∀ n : ℕ, {p ∈ A | p.1 = n}.Finite) ∧
      {p ∈ A | g p.1 ≤ p.2}.Infinite ∧
      ((H ∩ supp B).Infinite → (B ∩ A).Infinite) ∧
      ∀ r ∈ R, Avoids r.1 (r.2 ∪ A) := by
  have rows : ∃ L ⊆ H, L.Infinite ∧ ((H ∩ supp B).Infinite → L ⊆ supp B) := by
    by_cases h : (H ∩ supp B).Infinite
    · exact ⟨_, inter_subset_left, h, fun _ ↦ inter_subset_right⟩
    exact ⟨H, Subset.rfl, hh, fun ht ↦ (h ht).elim⟩
  obtain ⟨L, hL, hl, hb⟩ := rows
  have pick (i : ℕ) : ∃ m : ℕ, i ∈ supp B → (i, m) ∈ B := by
    by_cases h : i ∈ supp B
    · obtain ⟨⟨n, m⟩, hn, rfl⟩ := h
      exact ⟨m, fun _ ↦ hn⟩
    exact ⟨0, fun hi ↦ (h hi).elim⟩
  choose b hpick using pick
  let P (i : ℕ) : Finset Y := {(i, g i), (i, b i)}
  have hp (i : ℕ) (p : Y) (hpi : p ∈ P i) : p.1 = i := by
    simp only [P, Finset.mem_insert, Finset.mem_singleton] at hpi
    rcases hpi with rfl | rfl <;> rfl
  obtain ⟨a, ha, hmem, hd⟩ := thin L hl P hp R hr fun r h ↦
    ⟨(he r h).1, fun n ↦ ((he r h).2 n).subset (inter_subset_inter_left _ hL)⟩
  let A := ⋃ j, (P (a j) : Set Y)
  have inf (u : ℕ → ℕ) : (range fun j ↦ (a j, u (a j))).Infinite :=
    infinite_range_of_injective fun _ _ heq ↦ ha.injective (congrArg Prod.fst heq)
  refine ⟨A, ?_, ?_, ?_, ?_, hd⟩
  · rintro _ ⟨p, hpA, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hpA
    rw [hp _ _ hj]
    exact hL (hmem j)
  · intro n
    apply (P n).finite_toSet.subset
    rintro p ⟨hpA, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hpA
    rw [hp _ _ hj]
    exact hj
  · apply (inf g).mono
    rintro _ ⟨j, rfl⟩
    exact ⟨mem_iUnion.mpr ⟨j, Finset.mem_insert_self _ _⟩, le_rfl⟩
  intro h
  apply (inf b).mono
  rintro _ ⟨j, rfl⟩
  exact ⟨hpick _ (hb h (hmem j)), mem_iUnion.mpr
    ⟨j, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩⟩

end TopologyByExample.TraceFan
