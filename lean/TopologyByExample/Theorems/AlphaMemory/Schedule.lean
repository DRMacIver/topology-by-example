/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGameHistory
public import TopologyByExample.Theorems.InfinitePairs
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Which previous moves may be consulted?

A relation R on the integers gives a schedule. At inning n one can
consult the moves at i < n with R i n. Strategies also know the
inning and, when responding, the current offer. An infinite set of
times with no mutual visibility permits the opponent to simulate a
game without memory. In the other case every infinite set of times
has an infinite subset with full mutual visibility in time order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Memory

open Games

variable {M N : Type*} {R : ℕ → ℕ → Prop}

/-- An infinite independent set in the graph of visible earlier moves. -/
def Independent (R : ℕ → ℕ → Prop) : Prop :=
  ∃ S : Set ℕ, S.Infinite ∧ ∀ i ∈ S, ∀ j ∈ S, i < j → ¬ R i j

/-- A response can see the inning number, the current offer, and
precisely the allowed earlier part of the input. -/
def Uses (R : ℕ → ℕ → Prop) (σ : ℕ → (ℕ → M) → N) : Prop :=
  ∀ (n : ℕ) (s t : ℕ → M), s n = t n → (∀ i < n, R i n → s i = t i) → σ n s = σ n t

/-- No infinite independent set means an infinite clique inside
every infinite set, by the infinite Ramsey theorem. -/
theorem clique (h : ¬Independent R) {S : Set ℕ} (hs : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ i ∈ T, ∀ j ∈ T, i < j → R i j := by
  let E (i j : ℕ) := R (min i j) (max i j)
  have he : ∀ ⦃i j⦄, E i j → E j i := by
    intro i j h
    rwa [show E j i = E i j from by unfold E; rw [min_comm j, max_comm j]]
  obtain ⟨T, ht, hi, hm | hm⟩ := infinite_pairwise_or_pairwise_not hs he
  · refine ⟨T, ht, hi, fun i ha j hb hij ↦ ?_⟩
    simpa only [E, min_eq_left hij.le, max_eq_right hij.le] using hm ha hb hij.ne
  refine (h ⟨T, hi, fun i ha j hb hij ↦ ?_⟩).elim
  simpa only [E, min_eq_left hij.le, max_eq_right hij.le] using hm ha hb hij.ne

private theorem agree {a b : ℕ → M} {n : ℕ} (h : past a n = past b n) :
    ∀ i < n, a i = b i := by
  induction n with
  | zero => exact fun _ hi ↦ (Nat.not_lt_zero _ hi).elim
  | succ n ih =>
    rw [past, past, List.cons.injEq] at h
    intro i hi
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | h'
    · exact h.1
    exact ih h.2 i h'

/-- The rule has a full-history presentation. It has no access to
future moves, even though it was written as a function on plays. -/
theorem Uses.history [Nonempty M] {σ : ℕ → (ℕ → M) → N} (hs : Uses R σ) :
    ∃ τ : List M → M → N, ∀ a : ℕ → M, ∀ n, τ (past a n) (a n) = σ n a := by
  have he (l : List M) (A : M) : ∃ s : ℕ → M, ∀ t : ℕ → M, ∀ n, past t n = l →
      t n = A → σ l.length s = σ n t := by
    by_cases h : ∃ a : ℕ → M, ∃ n, past a n = l ∧ a n = A
    · obtain ⟨a, n, rfl, rfl⟩ := h
      refine ⟨a, fun t m hm ha ↦ ?_⟩
      have : m = n := by simpa only [past_length] using congr_arg List.length hm
      subst m
      rw [past_length]
      exact hs _ _ _ ha.symm fun i hi _ ↦ agree hm.symm i hi
    exact ⟨Classical.arbitrary _, fun a n h₁ h₂ ↦ (h ⟨a, n, h₁, h₂⟩).elim⟩
  choose s h using he
  exact ⟨fun l A ↦ σ l.length (s l A), fun a n ↦ h _ _ a n rfl rfl⟩

/-- On an independent set, filling in one fixed move elsewhere lets
us simulate a strategy using only the current move and inning. -/
theorem Uses.interleave [Nonempty M] {σ : ℕ → (ℕ → M) → N} (hs : Uses R σ)
    (h : Independent R) :
    ∃ (φ : ℕ → ℕ) (τ : ℕ → M → N), StrictMono φ ∧
      ∀ a : ℕ → M, ∃ b : ℕ → M, ∀ n, b (φ n) = a n ∧ σ (φ n) b = τ n (a n) := by
  classical
  obtain ⟨S, hi, hn⟩ := h
  obtain ⟨φ, hp, hm⟩ := extraction_of_frequently_atTop
    (show ∃ᶠ n in atTop, n ∈ S from Nat.frequently_atTop_iff_infinite.mpr hi)
  let z := Classical.arbitrary M
  let u (n) (A : M) (i) := if i = φ n then A else z
  refine ⟨φ, fun n A ↦ σ (φ n) (u n A), hp, fun a ↦ ?_⟩
  let b := extend φ a (fun _ ↦ z)
  have hb (n) : b (φ n) = a n := hp.injective.extend_apply a _ n
  refine ⟨b, fun n ↦ ⟨hb n, hs _ _ _ ?_ ?_⟩⟩
  · exact (hb n).trans (ite_eq_left rfl).symm
  intro i hi hr
  have hh : ¬ ∃ m, φ m = i := by
    rintro ⟨m, rfl⟩
    exact hn _ (hm m) _ (hm n) hi hr
  exact (extend_apply' a (fun _ ↦ z) _ hh).trans (ite_eq_right hi.ne).symm

end TopologyByExample.Alpha.Memory
