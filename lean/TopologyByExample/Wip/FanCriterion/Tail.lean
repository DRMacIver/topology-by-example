/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Union
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Order.Filter.AtTopBot.Tendsto
import Mathlib.Order.Filter.Finite

/-!
# The tail lemma

Let `V n` be sets, for all natural numbers `n`. We consider sequences of sets which are contained in
`V` from some index on. Let `X k`, for `k` in an infinite set `A`, be sequences which agree with a
sequence `Y` below `k`, and suppose that `Y` is contained in `V` from the index `m` on. If the
sequence of the unions of all `X k n` with `k ∈ A` and `k ≤ n` is contained in `V` from some index
on, then almost all sequences `X k` with `k ∈ A` are contained in `V` from the *same* index `m` on.

The set `A` can be chosen so thin that these unions have at most `g n * w n` members, where `w`
bounds the size of the sequences and `g` is any given function which tends to infinity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter
open scoped Finset

namespace TopologyByExample.Capturing

variable {α ι : Type*} {V : ℕ → Set α}

/-- **The tail lemma.** The bound `m` for `Y` is a bound for almost all of the sequences `X k`. -/
theorem eventually_forall_subset {X : ℕ → ℕ → Set α} {Y : ℕ → Set α} {A : Set ℕ} {m : ℕ}
    (hY : ∀ n ≥ m, Y n ⊆ V n) (hX : ∀ k ∈ A, ∀ n < k, X k n ⊆ Y n)
    (hU : ∀ᶠ n in atTop, ∀ k ∈ A, k ≤ n → X k n ⊆ V n) :
    ∀ᶠ k in atTop, k ∈ A → ∀ n ≥ m, X k n ⊆ V n := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hU
  filter_upwards [eventually_ge_atTop N] with k hk hkA n hn
  rcases lt_or_ge n k with h | h
  · exact (hX k hkA n h).trans (hY n hn)
  · exact hN n (hk.trans h) k hkA h

/-- The tail lemma for finitely many sequences with one set of indices. -/
theorem eventually_forall_forall_subset [Finite ι] {X : ι → ℕ → ℕ → Set α} {Y : ι → ℕ → Set α}
    {A : Set ℕ} {m : ι → ℕ} (hY : ∀ i, ∀ n ≥ m i, Y i n ⊆ V n)
    (hX : ∀ i, ∀ k ∈ A, ∀ n < k, X i k n ⊆ Y i n)
    (hU : ∀ i, ∀ᶠ n in atTop, ∀ k ∈ A, k ≤ n → X i k n ⊆ V n) :
    ∀ᶠ k in atTop, k ∈ A → ∀ i, ∀ n ≥ m i, X i k n ⊆ V n :=
  (Filter.eventually_all.mpr fun i ↦ eventually_forall_subset (hY i) (hX i) (hU i)).mono
    fun _ h hk i ↦ h i hk

/-- **Thin sets of indices.** For each function which tends to infinity there is an infinite set
with at most `g n` members up to `n`. -/
theorem exists_infinite_card_le {g : ℕ → ℕ} (hg : Tendsto g atTop atTop) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ n, #{j ∈ Finset.range (n + 1) | a j ≤ n} ≤ g n := by
  have h (j : ℕ) : ∃ N, ∀ n ≥ N, j + 1 ≤ g n := eventually_atTop.mp (hg.eventually_ge_atTop (j + 1))
  choose N hN using h
  obtain ⟨a, ha, hNa⟩ : ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ j, N j ≤ a j := by
    refine ⟨fun j ↦ j + ∑ i ∈ Finset.range (j + 1), N i, strictMono_nat_of_lt_succ fun j ↦ ?_,
      fun j ↦ ?_⟩
    · have := Finset.sum_range_succ N (j + 1)
      omega
    · have := Finset.sum_range_succ N j
      dsimp only
      omega
  refine ⟨a, ha, fun n ↦ ?_⟩
  rcases Finset.eq_empty_or_nonempty {j ∈ Finset.range (n + 1) | a j ≤ n} with h | h
  · simp [h]
  · obtain ⟨-, hj⟩ := Finset.mem_filter.mp (Finset.max'_mem _ h)
    refine le_trans ?_ (hN _ n ((hNa _).trans hj))
    refine (Finset.card_le_card fun i hi ↦ ?_).trans (Finset.card_range _).le
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_max' _ i hi))

/-- The union of the sequences with a thin set of indices is small. -/
theorem card_biUnion_filter_le [DecidableEq α] {g w : ℕ → ℕ} {a : ℕ → ℕ}
    (ha : ∀ n, #{j ∈ Finset.range (n + 1) | a j ≤ n} ≤ g n) {X : ℕ → ℕ → Finset α}
    (hX : ∀ k n, #(X k n) ≤ w n) (n : ℕ) :
    #({j ∈ Finset.range (n + 1) | a j ≤ n}.biUnion fun j ↦ X (a j) n) ≤ g n * w n :=
  (Finset.card_biUnion_le_card_mul _ _ _ fun _ _ ↦ hX _ n).trans (Nat.mul_le_mul_right _ (ha n))

end TopologyByExample.Capturing
