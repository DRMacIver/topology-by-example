/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Laver

/-!
# Infinitely repeatable tails of labelled blocks

In a well quasi ordered sequence each sufficiently late member
embeds arbitrarily far ahead. Apply this to successive intervals in
a countable line with better quasi ordered labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.DendriteCombs

open BetterQuasiOrder

/-- A tail of any sequence in a well quasi order consists of elements
dominated arbitrarily far along the sequence. -/
theorem repeat_tail {Q : Type*} {R : Q → Q → Prop}
    (h : WellQuasiOrdered R) (a : ℕ → Q) :
    ∃ N, ∀ n ≥ N, ∀ m, ∃ k > m, R (a n) (a k) := by
  by_contra! hn
  choose i hi b hb using hn
  let u : ℕ → ℕ := Nat.rec 0 fun _ v ↦ max (i v) (b v) + 1
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun n ↦
    (hi (u n)).trans_lt ((le_max_left _ _).trans_lt (Nat.lt_succ_self _))
  obtain ⟨m, n, hmn, he⟩ := h fun j ↦ a (i (u j))
  have hlt : b (u m) < u (m + 1) := (le_max_right _ _).trans_lt (Nat.lt_succ_self _)
  exact hb _ _ (hlt.trans_le ((hu.monotone hmn).trans (hi _))) he

variable {I : Type} [LinearOrder I] {a : ℕ → I} {R : I → I → Prop}

/-- Successive half-open blocks. -/
def block (a : ℕ → I) (n : ℕ) : Set I := Ico (a n) (a (n + 1))

/-- A member of an increasing sequence is the first point of its block. -/
theorem block_start (ha : StrictMono a) (n : ℕ) : a n ∈ block a n :=
  ⟨le_rfl, ha (Nat.lt_succ_self n)⟩

/-- The blocks are pairwise disjoint. -/
theorem block_unique (ha : StrictMono a) {i : I} {m n : ℕ}
    (hm : i ∈ block a m) (hn : i ∈ block a n) : m = n := by
  apply le_antisymm
  · exact Nat.le_of_lt_succ (ha.lt_iff_lt.mp (hm.1.trans_lt hn.2))
  exact Nat.le_of_lt_succ (ha.lt_iff_lt.mp (hn.1.trans_lt hm.2))

/-- Points beyond the beginning and not in a block come after all blocks. -/
theorem beyond_blocks {i : I} (hi : a 0 ≤ i) (h : ¬ ∃ n, i ∈ block a n) :
    ∀ n, a n ≤ i := by
  intro n
  induction n with
  | zero => exact hi
  | succ n ih => exact le_of_not_gt fun he ↦ h ⟨n, ih, he⟩

/-- Embeddability between two blocks with respect to the label relation. -/
def Fits (R : I → I → Prop) (a : ℕ → I) (m n : ℕ) : Prop :=
  ∃ e : block a m → block a n, StrictMono e ∧ ∀ x, R x.val (e x).val

/-- Every block embeds arbitrarily late. -/
def Repeats (R : I → I → Prop) (a : ℕ → I) : Prop :=
  ∀ n m, ∃ k > m, Fits R a n k

/-- In a countable line with better quasi ordered labels, any sequence of
blocks repeats after an initial segment. -/
theorem repeats_tail [Countable I] (h : IsBQO R) (hr : ∀ i, R i i)
    (ht : ∀ ⦃i j k⦄, R i j → R j k → R i k) (a : ℕ → I) :
    ∃ N, ∀ M ≥ N, Repeats R (fun i ↦ a (M + i)) := by
  let w (n : ℕ) : Word I := { carrier := block a n, label := Subtype.val }
  obtain ⟨N, hN⟩ := repeat_tail (h.words hr ht).wellQuasiOrdered w
  refine ⟨N, fun M hM n m ↦ ?_⟩
  obtain ⟨k, hk, he⟩ := hN (M + n) (by omega) (M + m)
  have hmk : M + (k - M) = k := by omega
  refine ⟨k - M, by omega, ?_⟩
  change Fits R a (M + n) (M + (k - M))
  rwa [hmk]

end TopologyByExample.DendriteCombs
