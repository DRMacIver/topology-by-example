/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.GroupTheory.Commutator.Basic

/-!
# Thom's words in the free group on two generators

We define a doubly indexed family `thomWord n k` (`n : ℕ`, `k : ℤ`) of elements of
`FreeGroup (Fin 2)`, following the construction in the proof of Proposition 3.1 of A. Thom,
*Convergent sequences in discrete groups*, Canad. Math. Bull. 56 (2013):

* `thomWord 0 k = c_k a^{e(k)} c_k⁻¹` with `e(k) ≥ 1` and `e(k) = k` for `k ≥ 1`;
* `thomWord (n + 1) k = c_k ⁅⁅thomWord n (k - 1), thomWord n k⁆, thomWord n (k + 1)⁆ c_k⁻¹`.

Thom uses conjugators `aˡ b a⁻ˡ` forming a free family; here the conjugators `c_k` depend only on
`k mod 3` (they are `a b`, `a⁻¹ b` and `b`). With this choice the words are reduced as written,
which gives a direct proof that they are nontrivial and that their lengths grow strictly
(`thomWord_ne_one`, `thomWord_injective`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- The letter relation defining reduced words: no letter is followed by its inverse. -/
theorem isReduced_iff_isChain (L : List (Fin 2 × Bool)) :
    IsReduced L ↔ L.IsChain fun a b => a.1 = b.1 → a.2 = b.2 := Iff.rfl

/-- The formal inverse of a reduced word is reduced. -/
theorem isReduced_invRev {L : List (Fin 2 × Bool)} (h : IsReduced L) : IsReduced (invRev L) := by
  rw [isReduced_iff_isChain] at h ⊢
  rw [invRev, List.isChain_reverse, List.isChain_map]
  refine h.imp fun x y hxy e => ?_
  simp only [Bool.not_inj_iff] at *
  exact (hxy e.symm).symm

/-- A *segment*: a reduced word with prescribed first and last letters. -/
def IsSeg (L : List (Fin 2 × Bool)) (h l : Fin 2 × Bool) : Prop :=
  IsReduced L ∧ L.head? = some h ∧ L.getLast? = some l

/-- The inverse of a letter. -/
def flipL (x : Fin 2 × Bool) : Fin 2 × Bool := (x.1, !x.2)

/-- Inverting a letter twice gives the letter back. -/
theorem flipL_flipL (x : Fin 2 × Bool) : flipL (flipL x) = x := by
  simp [flipL]

/-- Concatenation of segments whose junction does not cancel. -/
theorem IsSeg.append {L₁ L₂ : List (Fin 2 × Bool)} {h₁ l₁ h₂ l₂ : Fin 2 × Bool}
    (s₁ : IsSeg L₁ h₁ l₁) (s₂ : IsSeg L₂ h₂ l₂) (hj : h₂ ≠ flipL l₁) :
    IsSeg (L₁ ++ L₂) h₁ l₂ := by
  obtain ⟨r₁, a₁, b₁⟩ := s₁
  obtain ⟨r₂, a₂, b₂⟩ := s₂
  refine ⟨r₁.append r₂ ?_, ?_, ?_⟩
  · intro x hx y hy e
    rw [b₁, Option.mem_some_iff] at hx
    rw [a₂, Option.mem_some_iff] at hy
    subst hx hy
    by_contra hne
    apply hj
    rcases h₂ with ⟨c, d⟩
    rcases l₁ with ⟨c', d'⟩
    simp only at e hne
    subst e
    simp only [flipL, Prod.mk.injEq, true_and]
    cases d <;> cases d' <;> simp_all
  · cases L₁ with
    | nil => simp at a₁
    | cons _ _ => simpa using a₁
  · rcases L₂.eq_nil_or_concat with h | ⟨L, x, rfl⟩
    · subst h; simp at a₂
    · simpa [← List.append_assoc] using b₂

/-- The inverse of a segment. -/
theorem IsSeg.invRev {L : List (Fin 2 × Bool)} {h l : Fin 2 × Bool} (s : IsSeg L h l) :
    IsSeg (FreeGroup.invRev L) (flipL l) (flipL h) := by
  obtain ⟨r, a, b⟩ := s
  refine ⟨isReduced_invRev r, ?_, ?_⟩
  · simp only [FreeGroup.invRev, List.head?_reverse, List.getLast?_map, b]
    rfl
  · simp only [FreeGroup.invRev, List.getLast?_reverse, List.head?_map, a]
    rfl

/-- A segment is nonempty. -/
theorem IsSeg.ne_nil {L : List (Fin 2 × Bool)} {h l : Fin 2 × Bool} (s : IsSeg L h l) :
    L ≠ [] := by
  rintro rfl
  simp [IsSeg] at s

/-- Two reduced words representing the same element are equal. -/
theorem eq_of_isReduced {L₁ L₂ : List (Fin 2 × Bool)} (h₁ : IsReduced L₁) (h₂ : IsReduced L₂)
    (h : mk L₁ = mk L₂) : L₁ = L₂ := by
  rw [← h₁.reduce_eq, ← h₂.reduce_eq]
  exact reduce.sound h

/-! ### The words -/

/-- The residue class of `k` modulo `3`, as `0`, `1` or `2`. -/
theorem emod_three_cases (k : ℤ) : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega

/-- First letter of the conjugator `c_k`: `a`, `a⁻¹` or `b` according to `k mod 3`. -/
def headL (k : ℤ) : Fin 2 × Bool :=
  if k % 3 = 0 then (0, true) else if k % 3 = 1 then (0, false) else (1, true)

/-- The conjugator `c_k` as a word: `a b`, `a⁻¹ b` or `b` according to `k mod 3`. -/
def conjList (k : ℤ) : List (Fin 2 × Bool) :=
  if k % 3 = 0 then [(0, true), (1, true)]
  else if k % 3 = 1 then [(0, false), (1, true)] else [(1, true)]

/-- The conjugator `c_k` is a segment from `headL k` to `b`. -/
theorem isSeg_conjList (k : ℤ) : IsSeg (conjList k) (headL k) (1, true) := by
  unfold conjList headL IsSeg
  split_ifs <;> simp [IsReduced]

/-- The heads at `k - 1`, `k`, `k + 1` are pairwise distinct. -/
theorem headL_ne (k : ℤ) :
    headL (k - 1) ≠ headL k ∧ headL k ≠ headL (k + 1) ∧ headL (k - 1) ≠ headL (k + 1) := by
  rcases emod_three_cases k with h | h | h
  · have h1 : (k - 1) % 3 = 2 := by omega
    have h2 : (k + 1) % 3 = 1 := by omega
    simp [headL, h, h1, h2]
  · have h1 : (k - 1) % 3 = 0 := by omega
    have h2 : (k + 1) % 3 = 2 := by omega
    simp [headL, h, h1, h2]
  · have h1 : (k - 1) % 3 = 1 := by omega
    have h2 : (k + 1) % 3 = 0 := by omega
    simp [headL, h, h1, h2]

/-- No head is the letter `b⁻¹`. -/
theorem headL_ne_binv (k : ℤ) : headL k ≠ (1, false) := by
  unfold headL; split_ifs <;> simp

/-- The exponent of `a` in the base word at index `k`: `k` for `k ≥ 1`, `1 - k` otherwise. -/
def baseExp (k : ℤ) : ℕ := if 1 ≤ k then k.toNat else (1 - k).toNat

/-- The base exponents are positive. -/
theorem baseExp_pos (k : ℤ) : 0 < baseExp k := by
  unfold baseExp; split_ifs <;> omega

/-- For `k ≥ 1` the base exponent is `k`. -/
theorem baseExp_of_pos {k : ℤ} (hk : 1 ≤ k) : (baseExp k : ℤ) = k := by
  simp [baseExp, hk]
  omega

/-- The word `[[x, y], z] = x y x⁻¹ y⁻¹ z y x y⁻¹ x⁻¹ z⁻¹` of three words. -/
def commList (x y z : List (Fin 2 × Bool)) : List (Fin 2 × Bool) :=
  x ++ y ++ invRev x ++ invRev y ++ z ++ y ++ x ++ invRev y ++ invRev x ++ invRev z

/-- The words of Thom's construction (as lists of letters). -/
def thomList : ℕ → ℤ → List (Fin 2 × Bool)
  | 0, k => conjList k ++ List.replicate (baseExp k) (0, true) ++ invRev (conjList k)
  | n + 1, k => conjList k ++ commList (thomList n (k - 1)) (thomList n k) (thomList n (k + 1)) ++
      invRev (conjList k)

/-- The elements of Thom's construction. -/
def thomWord (n : ℕ) (k : ℤ) : FreeGroup (Fin 2) := mk (thomList n k)

/-- The conjugator `c_k`. -/
def thomConj (k : ℤ) : FreeGroup (Fin 2) := mk (conjList k)

/-- The word `commList x y z` represents the double commutator `⁅⁅x, y⁆, z⁆`. -/
theorem mk_commList (x y z : List (Fin 2 × Bool)) :
    mk (commList x y z) = ⁅⁅mk x, mk y⁆, mk z⁆ := by
  simp only [commList, ← mul_mk, ← inv_mk, commutatorElement_def, mul_assoc, mul_inv_rev,
    inv_inv]

/-- The base words: `c_k a^{e(k)} c_k⁻¹`. -/
theorem thomWord_zero (k : ℤ) :
    thomWord 0 k = thomConj k * of 0 ^ baseExp k * (thomConj k)⁻¹ := by
  simp only [thomWord, thomList, thomConj, ← mul_mk, ← inv_mk]
  congr 2
  induction baseExp k with
  | zero => rfl
  | succ m ih => rw [List.replicate_succ', ← mul_mk, ih, pow_succ]; rfl

/-- The recursion: `thomWord (n + 1) k = c_k ⁅⁅w (k - 1), w k⁆, w (k + 1)⁆ c_k⁻¹`. -/
theorem thomWord_succ (n : ℕ) (k : ℤ) :
    thomWord (n + 1) k = thomConj k *
      ⁅⁅thomWord n (k - 1), thomWord n k⁆, thomWord n (k + 1)⁆ * (thomConj k)⁻¹ := by
  simp only [thomWord, thomList, thomConj, ← mul_mk, ← inv_mk, mk_commList]

/-- A word conjugated by `c_k` is a segment, provided its ends do not cancel against `b^{±1}`. -/
theorem isSeg_conj {L : List (Fin 2 × Bool)} {h l : Fin 2 × Bool} (k : ℤ) (s : IsSeg L h l)
    (hh : h ≠ (1, false)) (hl : l ≠ (1, true)) :
    IsSeg (conjList k ++ L ++ invRev (conjList k)) (headL k) (flipL (headL k)) := by
  have hc := isSeg_conjList k
  have hc' : IsSeg (invRev (conjList k)) (1, false) (flipL (headL k)) := by
    simpa [flipL] using hc.invRev
  refine (hc.append s ?_).append hc' ?_
  · simpa [flipL] using hh
  · intro e
    apply hl
    have := congrArg flipL e
    exact (by simpa [flipL_flipL, flipL] using this : ((1 : Fin 2), true) = l).symm

/-- Every word `thomList n k` is a segment from `headL k` to its inverse. -/
theorem isSeg_thomList (n : ℕ) (k : ℤ) : IsSeg (thomList n k) (headL k) (flipL (headL k)) := by
  induction n generalizing k with
  | zero =>
    have hr : IsSeg (List.replicate (baseExp k) ((0 : Fin 2), true)) (0, true) (0, true) := by
      obtain ⟨m, hm⟩ : ∃ m, baseExp k = m + 1 := ⟨_, (Nat.succ_pred_eq_of_pos (baseExp_pos k)).symm⟩
      refine ⟨?_, ?_, ?_⟩
      · exact List.isChain_replicate_of_rel _ (fun _ => rfl)
      · simp [hm, List.replicate_succ]
      · simp [hm, List.replicate_succ']
    exact isSeg_conj k hr (by simp) (by simp)
  | succ n ih =>
    obtain ⟨h1, h2, h3⟩ := headL_ne k
    have h1' := h1.symm
    have h2' := h2.symm
    have h3' := h3.symm
    have sx := ih (k - 1)
    have sy := ih k
    have sz := ih (k + 1)
    have sx' := sx.invRev
    have sy' := sy.invRev
    have sz' := sz.invRev
    rw [flipL_flipL] at sx' sy' sz'
    have hc : IsSeg (commList (thomList n (k - 1)) (thomList n k) (thomList n (k + 1)))
        (headL (k - 1)) (flipL (headL (k + 1))) := by
      unfold commList
      refine ((((((((sx.append sy ?_).append sx' ?_).append sy' ?_).append sz ?_).append sy
        ?_).append sx ?_).append sy' ?_).append sx' ?_).append sz' ?_
      all_goals simp only [flipL_flipL]
      all_goals assumption
    refine isSeg_conj k hc (headL_ne_binv _) ?_
    intro e
    apply headL_ne_binv (k + 1)
    have := congrArg flipL e
    simpa [flipL_flipL, flipL] using this

/-- Thom's words are nontrivial. -/
theorem thomWord_ne_one (n : ℕ) (k : ℤ) : thomWord n k ≠ 1 := by
  intro h
  have s := isSeg_thomList n k
  have := eq_of_isReduced s.1 IsReduced.nil (by rw [← one_eq_mk]; exact h)
  exact s.ne_nil this

/-- The length of the words grows strictly with `n`. -/
theorem length_thomList_lt (n : ℕ) (k : ℤ) :
    (thomList n k).length < (thomList (n + 1) k).length := by
  have := List.length_pos_of_ne_nil (isSeg_thomList n k).ne_nil
  simp only [thomList, commList, List.length_append, invRev_length]
  omega

/-- For fixed `k`, the lengths of the words are strictly increasing in `n`. -/
theorem length_thomList_strictMono (k : ℤ) : StrictMono fun n => (thomList n k).length :=
  strictMono_nat_of_lt_succ fun n => length_thomList_lt n k

/-- Thom's words with a fixed `k` are pairwise distinct. -/
theorem thomWord_injective (k : ℤ) : Function.Injective fun n => thomWord n k := by
  intro m n h
  have := eq_of_isReduced (isSeg_thomList m k).1 (isSeg_thomList n k).1 h
  exact (length_thomList_strictMono k).injective (congrArg List.length this)

end TopologyByExample.OpenProblems.Solutions.TbeOp0461
