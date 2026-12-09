/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SharpPrelim

/-!
# A greedy choice of pairwise disjoint finite sets

Two combinatorial lemmas used in the proof of the selector dichotomy (De Bondt–Farah–Vignati,
Proposition 3.7, in our coding):

* `exists_disjoint_subsets`: given finite sets `A n` and sizes `c n` with
  `c n + ∑ i < n, c i ≤ |A n|` whenever `c n ≠ 0`, one can choose pairwise disjoint `B n ⊆ A n`
  with `|B n| = c n` (greedily, in the order of `ℕ`).
* `exists_disjoint_subsets_tree`: the same for finite binary strings `s` in a set `M`, with
  `|B s| = 2 ^ |s|`, provided `|A s| ≥ 2·4^|s| + 2^|s|`. Strings are enumerated by `idx`, the
  binary expansion of `1⌢s` read with the head of the list as the least significant digit, so that
  `2 ^ |s| ≤ idx s < 2 ^ (|s| + 1)`.

These replace Lemma 3.8 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint); the constants and the enumeration are our own choices. The
facts are elementary and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Greedy choice along `ℕ` -/

/-- One greedy step: a subset of `A n \ U` of size `c n` if there is one, else `∅`. -/
def greedyStep (A : ℕ → Finset ℕ) (c : ℕ → ℕ) (n : ℕ) (U : Finset ℕ) : Finset ℕ := by
  classical
  exact if h : ∃ T ⊆ A n \ U, T.card = c n then h.choose else ∅

/-- The union of the first `n` greedily chosen sets. -/
def greedyUnion (A : ℕ → Finset ℕ) (c : ℕ → ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 => greedyUnion A c n ∪ greedyStep A c n (greedyUnion A c n)

variable (A : ℕ → Finset ℕ) (c : ℕ → ℕ)

/-- A greedy step chooses inside `A n \ U`. -/
lemma greedyStep_subset (n : ℕ) (U : Finset ℕ) : greedyStep A c n U ⊆ A n \ U := by
  classical
  unfold greedyStep
  split_ifs with h
  · exact h.choose_spec.1
  · exact Finset.empty_subset _

/-- A greedy step has at most `c n` elements. -/
lemma card_greedyStep_le (n : ℕ) (U : Finset ℕ) : (greedyStep A c n U).card ≤ c n := by
  classical
  unfold greedyStep
  split_ifs with h
  · exact h.choose_spec.2.le
  · simp

/-- A greedy step has exactly `c n` elements when such a subset exists. -/
lemma card_greedyStep {n : ℕ} {U : Finset ℕ} (h : ∃ T ⊆ A n \ U, T.card = c n) :
    (greedyStep A c n U).card = c n := by
  classical
  unfold greedyStep
  rw [dite_eq_left_of_eq_true (eq_true h)]
  exact h.choose_spec.2

/-- The first `n` greedy choices have at most `∑ i < n, c i` elements in all. -/
lemma card_greedyUnion_le (n : ℕ) :
    (greedyUnion A c n).card ≤ ∑ i ∈ Finset.range n, c i := by
  classical
  induction n with
  | zero => simp [greedyUnion]
  | succ n ih =>
    rw [greedyUnion, Finset.sum_range_succ]
    exact (Finset.card_union_le _ _).trans (add_le_add ih (card_greedyStep_le A c _ _))

/-- The unions of the greedy choices increase. -/
lemma greedyUnion_mono : Monotone (greedyUnion A c) := by
  classical
  refine monotone_nat_of_le_succ fun n => ?_
  rw [greedyUnion]
  exact Finset.subset_union_left

/-- **Greedy choice.** If `c n + ∑ i < n, c i ≤ |A n|` whenever `c n ≠ 0`, there are pairwise
disjoint `B n ⊆ A n` with `|B n| = c n`. -/
theorem exists_disjoint_subsets
    (h : ∀ n, c n ≠ 0 → c n + ∑ i ∈ Finset.range n, c i ≤ (A n).card) :
    ∃ B : ℕ → Finset ℕ, (∀ n, B n ⊆ A n) ∧ (∀ n, (B n).card = c n) ∧
      Pairwise (Disjoint on B) := by
  classical
  refine ⟨fun n => greedyStep A c n (greedyUnion A c n), fun n => ?_, fun n => ?_, ?_⟩
  · exact (greedyStep_subset A c n _).trans Finset.sdiff_subset
  · refine card_greedyStep A c ?_
    by_cases hc : c n = 0
    · exact ⟨∅, Finset.empty_subset _, by simp [hc]⟩
    · refine Finset.exists_subset_card_eq ?_
      have h1 := h n hc
      have h2 := card_greedyUnion_le A c n
      have h3 := Finset.le_card_sdiff (greedyUnion A c n) (A n)
      omega
  · have key : ∀ i j, i < j → Disjoint (greedyStep A c i (greedyUnion A c i))
        (greedyStep A c j (greedyUnion A c j)) := by
      intro i j hij
      have hi : greedyStep A c i (greedyUnion A c i) ⊆ greedyUnion A c j := by
        refine Finset.Subset.trans ?_ (greedyUnion_mono A c (Nat.succ_le_of_lt hij))
        rw [greedyUnion]
        exact Finset.subset_union_right
      have hj := greedyStep_subset A c j (greedyUnion A c j)
      refine Finset.disjoint_left.2 fun x hx hx' => ?_
      exact (Finset.mem_sdiff.1 (hj hx')).2 (hi hx)
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · exact (key j i h).symm

/-! ### Enumerating finite binary strings -/

/-- An injective enumeration of finite binary strings with `2 ^ |s| ≤ idx s < 2 ^ (|s| + 1)`:
the binary expansion of `1⌢s`, with the head of the list as the least significant digit. -/
def idx : List Bool → ℕ
  | [] => 1
  | b :: s => 2 * idx s + b.toNat

/-- Lower bound for `idx`. -/
lemma two_pow_le_idx (s : List Bool) : 2 ^ s.length ≤ idx s := by
  induction s with
  | nil => simp [idx]
  | cons b s ih =>
    simp only [idx, List.length_cons, pow_succ]
    omega

/-- Upper bound for `idx`. -/
lemma idx_lt (s : List Bool) : idx s < 2 ^ (s.length + 1) := by
  induction s with
  | nil => simp [idx]
  | cons b s ih =>
    have hb : b.toNat ≤ 1 := Bool.toNat_le b
    simp only [idx, List.length_cons, pow_succ] at ih ⊢
    omega

/-- `idx` is injective. -/
lemma idx_injective : Injective idx := by
  intro s
  induction s with
  | nil =>
    intro t ht
    cases t with
    | nil => rfl
    | cons b t =>
      have := two_pow_le_idx t
      have h1 : 1 ≤ 2 ^ t.length := Nat.one_le_two_pow
      simp only [idx] at ht
      omega
  | cons b s ih =>
    intro t ht
    cases t with
    | nil =>
      have := two_pow_le_idx s
      have h1 : 1 ≤ 2 ^ s.length := Nat.one_le_two_pow
      simp only [idx] at ht
      omega
    | cons b' t =>
      simp only [idx] at ht
      have hb : b = b' ∧ idx s = idx t := by
        cases b <;> cases b' <;> simp only [Bool.toNat_false, Bool.toNat_true] at ht <;>
          first | exact ⟨rfl, by omega⟩ | omega
      rw [hb.1, ih hb.2]

/-- **Greedy choice along the binary tree.** For finite sets `A s` with
`2·4^|s| + 2^|s| ≤ |A s|` for `s ∈ M`, there are pairwise disjoint `B s ⊆ A s` with
`|B s| = 2^|s|` for `s ∈ M`. -/
theorem exists_disjoint_subsets_tree (M : Set (List Bool)) (A : List Bool → Finset ℕ)
    (hA : ∀ s ∈ M, 2 * 4 ^ s.length + 2 ^ s.length ≤ (A s).card) :
    ∃ B : List Bool → Finset ℕ, (∀ s, B s ⊆ A s) ∧ (∀ s ∈ M, (B s).card = 2 ^ s.length) ∧
      Pairwise (Disjoint on B) := by
  classical
  let sOf : ℕ → List Bool := fun n => if h : ∃ s, idx s = n then h.choose else []
  have hsOf : ∀ s, sOf (idx s) = s := fun s => by
    have h : ∃ t, idx t = idx s := ⟨s, rfl⟩
    simp only [sOf, dite_eq_left_of_eq_true (eq_true h)]
    exact idx_injective h.choose_spec
  let P : ℕ → Prop := fun n => ∃ s ∈ M, idx s = n
  let A' : ℕ → Finset ℕ := fun n => if P n then A (sOf n) else ∅
  let c' : ℕ → ℕ := fun n => if P n then 2 ^ (sOf n).length else 0
  have hc's : ∀ s ∈ M, c' (idx s) = 2 ^ s.length := fun s hs => by
    have hPs : P (idx s) := ⟨s, hs, rfl⟩
    simp only [c', hPs, ite_true, hsOf]
  have hA's : ∀ s ∈ M, A' (idx s) = A s := fun s hs => by
    have hPs : P (idx s) := ⟨s, hs, rfl⟩
    simp only [A', hPs, ite_true, hsOf]
  have hc'le : ∀ i, c' i ≤ i := by
    intro i
    by_cases hi : P i
    · have hi' := hi
      obtain ⟨s, -, rfl⟩ := hi'
      simp only [c', hi, ite_true, hsOf]
      exact two_pow_le_idx s
    · simp [c', hi]
  obtain ⟨B', hB'A, hB'c, hB'd⟩ := exists_disjoint_subsets A' c' (by
    intro n hn
    have hP : P n := by
      by_contra hP
      exact hn (by simp [c', hP])
    obtain ⟨s, hsM, rfl⟩ := hP
    rw [hc's s hsM, hA's s hsM]
    have hsum : ∑ i ∈ Finset.range (idx s), c' i ≤ 2 * 4 ^ s.length := by
      have h1 : ∑ i ∈ Finset.range (idx s), c' i ≤ ∑ i ∈ Finset.range (idx s), i :=
        Finset.sum_le_sum fun i _ => hc'le i
      have h2 := Finset.sum_range_id_mul_two (idx s)
      have h3 := idx_lt s
      have h4 : idx s * (idx s - 1) ≤ idx s * idx s := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
      have h5 : idx s * idx s ≤ 2 ^ (s.length + 1) * 2 ^ (s.length + 1) :=
        Nat.mul_le_mul h3.le h3.le
      have h6 : 2 ^ (s.length + 1) * 2 ^ (s.length + 1) = 4 * 4 ^ s.length := by
        rw [← pow_add, show s.length + 1 + (s.length + 1) = 2 * s.length + 2 by ring, pow_add,
          pow_mul]
        norm_num
        ring
      omega
    have := hA s hsM
    omega)
  refine ⟨fun s => B' (idx s), fun s => ?_, fun s hs => ?_, ?_⟩
  · refine (hB'A (idx s)).trans ?_
    simp only [A']
    split_ifs
    · rw [hsOf]
    · exact Finset.empty_subset _
  · rw [hB'c (idx s)]
    exact hc's s hs
  · intro s t hst
    exact hB'd (idx_injective.ne hst)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
