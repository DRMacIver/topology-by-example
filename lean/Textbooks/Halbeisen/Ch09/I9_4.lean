/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.4: the bounding number is at most the reaping number

The item states that the bounding number `𝔟` is at most the reaping number `𝔯`. Both are glossary definitions of
type `Cardinal.{0}`: `boundingNumber` is the least cardinality of an unbounded family of functions `ℕ → ℕ`, and
`reapingNumber` is the least cardinality of a reaping family of infinite subsets of the naturals. The statement is
about those two named objects and needs no hypothesis, since the glossary already supplies the witnesses that make
both minima meaningful.

The proof argues by contradiction. Suppose a reaping family `R` had fewer than `𝔟` members. Sending each member to
its increasing enumeration gives a family of functions with fewer than `𝔟` members, which is therefore bounded by
some `f`. From `f` we build a set, the union of the stair intervals `[a_{2j}, a_{2j+1})` for a strictly increasing
sequence `a` determined by `f`. Every member of `R` meets every late interval of the sequence, so the set splits
every member of `R`, contradicting reapingness. The item has a single claim, and no part of it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- The stair sequence of `f`: it starts at `0` and each step jumps past `f` and past the current value. -/
private def stairSeq (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => f (stairSeq f k) + stairSeq f k + 1

private lemma stairSeq_succ (f : ℕ → ℕ) (k : ℕ) :
    stairSeq f (k + 1) = f (stairSeq f k) + stairSeq f k + 1 := rfl

private lemma stairSeq_strictMono (f : ℕ → ℕ) : StrictMono (stairSeq f) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  rw [stairSeq_succ]
  omega

private lemma le_stairSeq (f : ℕ → ℕ) (k : ℕ) : k ≤ stairSeq f k :=
  (stairSeq_strictMono f).id_le k

/-- The union of the even-indexed stair intervals `[a_{2j}, a_{2j+1})`. -/
private def stairSet (f : ℕ → ℕ) : Set ℕ :=
  {m | ∃ j, stairSeq f (2 * j) ≤ m ∧ m < stairSeq f (2 * j + 1)}

private lemma stairSet_infinite (f : ℕ → ℕ) : (stairSet f).Infinite := by
  refine Set.infinite_of_forall_exists_gt fun M => ?_
  have hlt : stairSeq f (2 * (M + 1)) < stairSeq f (2 * (M + 1) + 1) :=
    stairSeq_strictMono f (by omega)
  refine ⟨stairSeq f (2 * (M + 1)), ⟨M + 1, le_rfl, hlt⟩, ?_⟩
  have := le_stairSeq f (2 * (M + 1))
  omega

/-- Every infinite `y` that is dominated by `f` on its enumeration meets each late stair interval. -/
private lemma meets_stairSeq (f : ℕ → ℕ) {y : Set ℕ} (hy : y.Infinite) {N : ℕ}
    (hN : ∀ n, N ≤ n → Nat.nth (fun n => n ∈ y) n < f n) (k : ℕ) (hk : N ≤ k) :
    ∃ m ∈ y, stairSeq f k ≤ m ∧ m < stairSeq f (k + 1) := by
  have hy' : (Set.ofPred fun n => n ∈ y).Infinite := hy
  refine ⟨Nat.nth (fun n => n ∈ y) (stairSeq f k), Nat.nth_mem_of_infinite hy' _, ?_, ?_⟩
  · exact (Nat.nth_strictMono hy').id_le _
  · have h1 := hN (stairSeq f k) (le_trans hk (le_stairSeq f k))
    rw [stairSeq_succ]
    omega

/-- The stair set splits every infinite `y` whose enumeration is eventually below `f`. -/
private lemma stairSet_splits {f : ℕ → ℕ} {y : Set ℕ} (hy : y ∈ infSubsets (Set.univ : Set ℕ))
    (hf : EventuallyLT (Nat.nth (fun n => n ∈ y)) f) : Splits (stairSet f) y := by
  obtain ⟨N, hN⟩ := hf
  have hyi : y.Infinite := ((mem_infSubsets_nat _ _).1 hy).2
  have hmeet := meets_stairSeq f hyi hN
  constructor
  · refine Set.infinite_of_forall_exists_gt fun M => ?_
    obtain ⟨m, hmy, hlo, hhi⟩ := hmeet (2 * (M + N + 1)) (by omega)
    have hle := le_stairSeq f (2 * (M + N + 1))
    exact ⟨m, ⟨hmy, M + N + 1, hlo, hhi⟩, by omega⟩
  · refine Set.infinite_of_forall_exists_gt fun M => ?_
    obtain ⟨m, hmy, hlo, hhi⟩ := hmeet (2 * (M + N + 1) + 1) (by omega)
    have hle := le_stairSeq f (2 * (M + N + 1) + 1)
    refine ⟨m, ⟨hmy, ?_⟩, by omega⟩
    rintro ⟨j, hj1, hj2⟩
    rcases le_or_gt (2 * j + 1) (2 * (M + N + 1) + 1) with h | h
    · have hmono := (stairSeq_strictMono f).monotone h
      omega
    · have hmono := (stairSeq_strictMono f).monotone (show 2 * (M + N + 1) + 1 + 1 ≤ 2 * j by omega)
      omega

/-- Halbeisen 9.4. The bounding number `𝔟` is at most the reaping number `𝔯`. -/
theorem bounding_le_reaping : boundingNumber ≤ reapingNumber := by
  obtain ⟨R, hR, hcard⟩ := reapingNumber_exists_witness
  rw [← hcard]
  by_contra hlt
  push Not at hlt
  have hGcard : #((fun y : Set ℕ => Nat.nth (fun n => n ∈ y)) '' R) ≤ #R := Cardinal.mk_image_le
  have hnot : ¬ IsUnboundedFamily ((fun y : Set ℕ => Nat.nth (fun n => n ∈ y)) '' R) := fun hU =>
    absurd ((boundingNumber_le_of_witness hU).trans hGcard) (not_le.2 hlt)
  unfold IsUnboundedFamily at hnot
  push Not at hnot
  obtain ⟨f, hf⟩ := hnot
  exact hR.2 ⟨stairSet f, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, stairSet_infinite f⟩,
    fun y hy => stairSet_splits (hR.1 hy) (hf _ (Set.mem_image_of_mem _ hy))⟩

end Halbeisen
