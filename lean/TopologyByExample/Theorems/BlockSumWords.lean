/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockSums
public import Mathlib.Data.List.Chain
import Mathlib.Order.WellFoundedSet
import Mathlib.Tactic.Linarith

/-!
# Sums of blocks given by four words

Four finite words `A`, `N`, `Z`, `B` in the four kinds of blocks describe the sequence of blocks
that reads `A`, then `N` repeated in the order type of the natural numbers, then `Z` repeated in the
order type of the integers, then `B`. The topological properties of the ordered sum of this sequence
are given by conditions on the words that can be decided by inspection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample

/-- The positions of the blocks: pairs of a part (`0` for `A` and `N`, `1` for `Z`, `2` for `B`) and
an integer. -/
def WordIndex (A N Z B : List OrderBlock) : Type :=
  {p : ℤ ×ₗ ℤ // (ofLex p).1 = 0 ∧ 0 ≤ (ofLex p).2 ∧ ((ofLex p).2 < A.length ∨ N ≠ []) ∨
    (ofLex p).1 = 1 ∧ Z ≠ [] ∨
    (ofLex p).1 = 2 ∧ 0 ≤ (ofLex p).2 ∧ (ofLex p).2 < B.length}

namespace WordIndex

variable {A N Z B : List OrderBlock}

noncomputable instance : LinearOrder (WordIndex A N Z B) := inferInstanceAs (LinearOrder
  {p : ℤ ×ₗ ℤ // (ofLex p).1 = 0 ∧ 0 ≤ (ofLex p).2 ∧ ((ofLex p).2 < A.length ∨ N ≠ []) ∨
    (ofLex p).1 = 1 ∧ Z ≠ [] ∨ (ofLex p).1 = 2 ∧ 0 ≤ (ofLex p).2 ∧ (ofLex p).2 < B.length})

instance : Countable (WordIndex A N Z B) := inferInstanceAs (Countable
  {p : ℤ × ℤ // p.1 = 0 ∧ 0 ≤ p.2 ∧ (p.2 < A.length ∨ N ≠ []) ∨
    p.1 = 1 ∧ Z ≠ [] ∨ p.1 = 2 ∧ 0 ≤ p.2 ∧ p.2 < B.length})

/-- The part of the sequence containing a position. -/
def part (x : WordIndex A N Z B) : ℤ := (ofLex x.val).1

/-- The integer coordinate of a position in its part. -/
def num (x : WordIndex A N Z B) : ℤ := (ofLex x.val).2

theorem prop (x : WordIndex A N Z B) : x.part = 0 ∧ 0 ≤ x.num ∧ (x.num < A.length ∨ N ≠ []) ∨
    x.part = 1 ∧ Z ≠ [] ∨ x.part = 2 ∧ 0 ≤ x.num ∧ x.num < B.length := x.property

/-- The position with given part and coordinate. -/
def mk (p n : ℤ) (h : p = 0 ∧ 0 ≤ n ∧ (n < A.length ∨ N ≠ []) ∨
    p = 1 ∧ Z ≠ [] ∨ p = 2 ∧ 0 ≤ n ∧ n < B.length) : WordIndex A N Z B := ⟨toLex (p, n), h⟩

@[simp] theorem part_mk (p n : ℤ) (h) : (mk (A := A) (N := N) (Z := Z) (B := B) p n h).part = p :=
  rfl

@[simp] theorem num_mk (p n : ℤ) (h) : (mk (A := A) (N := N) (Z := Z) (B := B) p n h).num = n :=
  rfl

theorem ext {x y : WordIndex A N Z B} (h : x.part = y.part) (h' : x.num = y.num) : x = y :=
  Subtype.ext (congrArg toLex (Prod.ext h h'))

theorem lt_iff {x y : WordIndex A N Z B} :
    x < y ↔ x.part < y.part ∨ x.part = y.part ∧ x.num < y.num := Prod.Lex.lt_iff

theorem le_iff {x y : WordIndex A N Z B} :
    x ≤ y ↔ x.part < y.part ∨ x.part = y.part ∧ x.num ≤ y.num := Prod.Lex.le_iff

/-- The kind of the block at a position. -/
def letter (x : WordIndex A N Z B) : OrderBlock :=
  if x.part = 0 then
    if x.num < A.length then A.getD x.num.toNat .point
    else N.getD ((x.num - A.length) % N.length).toNat .point
  else if x.part = 1 then Z.getD (x.num % Z.length).toNat .point
  else B.getD x.num.toNat .point

/-! ### Automorphisms of the index order -/

private theorem fixed_of_acc {I : Type*} [LinearOrder I] {x : I} (h : Acc (· < ·) x) :
    ∀ φ : I ≃o I, φ x = x := by
  induction h with
  | intro x _ ih =>
    intro φ
    rcases lt_trichotomy (φ x) x with h | h | h
    · exact φ.injective (ih _ h φ)
    · exact h
    · have h' : φ.symm x < x := by simpa using φ.symm.strictMono h
      have := ih _ h' φ
      rw [φ.apply_symm_apply] at this
      exact (h'.ne this.symm).elim

theorem acc_of_part_eq_zero {x : WordIndex A N Z B} (h : x.part = 0) : Acc (· < ·) x := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, x.num = n := ⟨x.num.toNat, by have := x.prop; omega⟩
  induction n using Nat.strong_induction_on generalizing x with
  | _ n ih =>
    refine ⟨_, fun y hy ↦ ?_⟩
    have h₁ := lt_iff.1 hy
    have h₂ := y.prop
    exact ih y.num.toNat (by omega) (by omega) (by omega)

theorem acc_of_part_eq_two {x : WordIndex A N Z B} (h : x.part = 2) : Acc (· > ·) x := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, x.num = B.length - n := ⟨(B.length - x.num).toNat, by
    have := x.prop; omega⟩
  induction n using Nat.strong_induction_on generalizing x with
  | _ n ih =>
    refine ⟨_, fun y hy ↦ ?_⟩
    have h₁ := lt_iff.1 hy
    have h₂ := y.prop
    exact ih (B.length - y.num).toNat (by omega) (by omega) (by omega)

theorem apply_eq_of_part_ne_one {x : WordIndex A N Z B} (h : x.part ≠ 1)
    (φ : WordIndex A N Z B ≃o WordIndex A N Z B) : φ x = x := by
  by_cases h₀ : x.part = 0
  · exact fixed_of_acc (acc_of_part_eq_zero h₀) φ
  · have h₂ : x.part = 2 := by have := x.prop; omega
    exact fixed_of_acc (I := (WordIndex A N Z B)ᵒᵈ) (x := OrderDual.toDual x)
      (acc_of_part_eq_two h₂) φ.dual

theorem part_apply (φ : WordIndex A N Z B ≃o WordIndex A N Z B) (x : WordIndex A N Z B) :
    (φ x).part = x.part := by
  by_cases h : x.part = 1
  · by_contra h'
    have := apply_eq_of_part_ne_one (x := φ x) (by rwa [h] at h') φ.symm
    rw [φ.symm_apply_apply] at this
    exact h' (by rw [← this])
  · rw [apply_eq_of_part_ne_one h]

/-- An automorphism translates the middle part. -/
theorem exists_translation (φ : WordIndex A N Z B ≃o WordIndex A N Z B) :
    ∃ k : ℤ, ∀ x, x.part = 1 → (φ x).num = x.num + k := by
  by_cases hZ : Z = []
  · refine ⟨0, fun x hx ↦ ?_⟩
    have := x.prop
    simp_all
  let m (n : ℤ) : WordIndex A N Z B := mk 1 n (.inr (.inl ⟨rfl, hZ⟩))
  have step (n : ℤ) : (φ (m (n + 1))).num = (φ (m n)).num + 1 := by
    have hcov : m n ⋖ m (n + 1) := by
      refine ⟨lt_iff.2 (.inr ⟨rfl, by simp [m]⟩), fun z hz hz' ↦ ?_⟩
      have h₁ := lt_iff.1 hz
      have h₂ := lt_iff.1 hz'
      simp only [m, part_mk, num_mk] at h₁ h₂
      omega
    have h := (apply_covBy_apply_iff φ).2 hcov
    have p₁ : (φ (m n)).part = 1 := part_apply φ _
    have p₂ : (φ (m (n + 1))).part = 1 := part_apply φ _
    have h₁ := lt_iff.1 h.lt
    rw [p₁, p₂] at h₁
    by_contra hne
    refine h.2 (c := m ((φ (m n)).num + 1)) ?_ ?_
    · exact lt_iff.2 (.inr ⟨p₁, by simp [m]⟩)
    · exact lt_iff.2 (.inr ⟨p₂.symm, by change (φ (m n)).num + 1 < _; omega⟩)
  have all (n : ℤ) : (φ (m n)).num = n + (φ (m 0)).num := by
    induction n using Int.induction_on with
    | zero => simp
    | succ n ih => rw [step, ih]; ring
    | pred n ih =>
      have := step (-n - 1)
      rw [show -(n : ℤ) - 1 + 1 = -n by ring, ih] at this
      linarith
  refine ⟨(φ (m 0)).num, fun x hx ↦ ?_⟩
  have : x = m x.num := ext hx rfl
  rw [this]
  exact all _

/-- The automorphism translating the middle part. -/
def shift (k : ℤ) : WordIndex A N Z B ≃o WordIndex A N Z B where
  toFun x := mk x.part (if x.part = 1 then x.num + k else x.num) (by
    have := x.prop
    split_ifs <;> simp_all)
  invFun x := mk x.part (if x.part = 1 then x.num - k else x.num) (by
    have := x.prop
    split_ifs <;> simp_all)
  left_inv x := ext rfl (by by_cases h : x.part = 1 <;> simp [h])
  right_inv x := ext rfl (by by_cases h : x.part = 1 <;> simp [h])
  map_rel_iff' {x y} := by
    change mk _ _ _ ≤ mk _ _ _ ↔ _
    rw [le_iff, le_iff]
    simp only [part_mk, num_mk]
    split_ifs <;> omega

theorem part_shift (k : ℤ) (x : WordIndex A N Z B) : (shift k x).part = x.part := rfl

theorem num_shift (k : ℤ) (x : WordIndex A N Z B) :
    (shift k x).num = if x.part = 1 then x.num + k else x.num := rfl

theorem preserves_shift (t : ℤ) :
    BlockSum.Preserves (letter (A := A) (N := N) (Z := Z) (B := B)) (shift (Z.length * t)) := by
  intro x
  by_cases h : x.part = 1
  · simp [letter, part_shift, num_shift, h]
  · simp [letter, part_shift, num_shift, h]

instance : Countable (WordIndex A N Z B ≃o WordIndex A N Z B) := by
  choose k hk using exists_translation (A := A) (N := N) (Z := Z) (B := B)
  refine Function.Injective.countable (f := k) fun φ ψ h ↦ OrderIso.ext (funext fun x ↦ ?_)
  refine ext ((part_apply φ x).trans (part_apply ψ x).symm) ?_
  by_cases hx : x.part = 1
  · rw [hk φ x hx, hk ψ x hx, h]
  · rw [apply_eq_of_part_ne_one hx, apply_eq_of_part_ne_one hx]

theorem apply_eq (hZ : Z = []) (φ : WordIndex A N Z B ≃o WordIndex A N Z B)
    (x : WordIndex A N Z B) : φ x = x :=
  apply_eq_of_part_ne_one (fun h ↦ by have := x.prop; simp_all) φ

theorem apply_comm (φ ψ : WordIndex A N Z B ≃o WordIndex A N Z B) (x : WordIndex A N Z B) :
    φ (ψ x) = ψ (φ x) := by
  by_cases hx : x.part = 1
  · obtain ⟨k, hk⟩ := exists_translation φ
    obtain ⟨l, hl⟩ := exists_translation ψ
    refine ext (by simp only [part_apply]) ?_
    rw [hk _ ((part_apply ψ x).trans hx), hl _ ((part_apply φ x).trans hx), hk x hx, hl x hx]
    ring
  · simp only [apply_eq_of_part_ne_one hx]

/-! ### The letters -/

private theorem getD_mem {l : List OrderBlock} {i : ℕ} (h : i < l.length) :
    l.getD i .point ∈ l := by
  simp [h]

theorem letter_zero_lt {x : WordIndex A N Z B} (h : x.part = 0) (h' : x.num < A.length) :
    letter x ∈ A := by
  have := x.prop
  rw [letter, ite_eq_left h, ite_eq_left h']
  exact getD_mem (by omega)

theorem letter_zero_ge {x : WordIndex A N Z B} (h : x.part = 0) (h' : ¬x.num < A.length) :
    letter x ∈ N := by
  have hN : N ≠ [] := by
    rcases x.prop with h | h | h
    · exact h.2.2.resolve_left h'
    · omega
    · omega
  have hl : (0 : ℤ) < N.length := by exact_mod_cast List.length_pos_iff.2 hN
  have h₁ := Int.emod_nonneg (x.num - A.length) hl.ne'
  have h₂ := Int.emod_lt_of_pos (x.num - A.length) hl
  rw [letter, ite_eq_left h, ite_eq_right h']
  exact getD_mem (by omega)

theorem letter_one {x : WordIndex A N Z B} (h : x.part = 1) : letter x ∈ Z := by
  have hZ : Z ≠ [] := by
    rcases x.prop with h | h | h
    · omega
    · exact h.2
    · omega
  have hl : (0 : ℤ) < Z.length := by exact_mod_cast List.length_pos_iff.2 hZ
  have h₁ := Int.emod_nonneg x.num hl.ne'
  have h₂ := Int.emod_lt_of_pos x.num hl
  rw [letter, ite_eq_right (by omega), ite_eq_left h]
  exact getD_mem (by omega)

theorem letter_two {x : WordIndex A N Z B} (h : x.part = 2) : letter x ∈ B := by
  have := x.prop
  rw [letter, ite_eq_right (by omega), ite_eq_right (by omega)]
  exact getD_mem (by omega)

theorem letter_mem (x : WordIndex A N Z B) : letter x ∈ A ++ N ++ Z ++ B := by
  simp only [List.mem_append]
  rcases x.prop with h | h | h
  · by_cases h' : x.num < A.length
    · exact .inl (.inl (.inl (letter_zero_lt h.1 h')))
    · exact .inl (.inl (.inr (letter_zero_ge h.1 h')))
  · exact .inl (.inr (letter_one h.1))
  · exact .inr (letter_two h.1)

theorem exists_letter_A {i : ℕ} (hi : i < A.length) :
    ∃ x : WordIndex A N Z B, x.part = 0 ∧ x.num = i ∧ letter x = A[i] :=
  ⟨mk 0 i (.inl ⟨rfl, by omega, .inl (by omega)⟩), rfl, rfl, by
    simp [letter, hi]⟩

theorem exists_letter_N {i : ℕ} (hi : i < N.length) (t : ℕ) :
    ∃ x : WordIndex A N Z B, x.part = 0 ∧ x.num = A.length + i + N.length * t ∧
      letter x = N[i] := by
  have h₀ : (0 : ℤ) ≤ N.length * t := by positivity
  refine ⟨mk 0 (A.length + i + N.length * t) (.inl ⟨rfl, by omega, .inr ?_⟩), rfl, rfl, ?_⟩
  · rintro rfl
    simp at hi
  · have : (A.length + i + N.length * t - A.length : ℤ) = i + N.length * t := by ring
    have h' : (i : ℤ) % N.length = i := Int.emod_eq_of_lt (by omega) (by omega)
    rw [letter, ite_eq_left (part_mk _ _ _), num_mk, ite_eq_right (by omega), this,
      Int.add_mul_emod_self_left, h']
    simp [hi]

theorem exists_letter_Z {i : ℕ} (hi : i < Z.length) (t : ℤ) :
    ∃ x : WordIndex A N Z B, x.part = 1 ∧ x.num = i + Z.length * t ∧ letter x = Z[i] := by
  refine ⟨mk 1 (i + Z.length * t) (.inr (.inl ⟨rfl, ?_⟩)), rfl, rfl, ?_⟩
  · rintro rfl
    simp at hi
  · have h' : (i : ℤ) % Z.length = i := Int.emod_eq_of_lt (by omega) (by omega)
    rw [letter, ite_eq_right (by simp), ite_eq_left (part_mk _ _ _), num_mk,
      Int.add_mul_emod_self_left, h']
    simp [hi]

theorem exists_letter_B {i : ℕ} (hi : i < B.length) :
    ∃ x : WordIndex A N Z B, x.part = 2 ∧ x.num = i ∧ letter x = B[i] :=
  ⟨mk 2 i (.inr (.inr ⟨rfl, by omega, by omega⟩)), rfl, rfl, by
    simp [letter, hi]⟩

theorem exists_of_mem {b : OrderBlock} (h : b ∈ A ++ N ++ Z ++ B) :
    ∃ x : WordIndex A N Z B, letter x = b := by
  simp only [List.mem_append] at h
  rcases h with ((h | h) | h) | h <;> obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem h
  · exact (exists_letter_A hi).imp fun _ h ↦ h.2.2
  · exact (exists_letter_N hi 0).imp fun _ h ↦ h.2.2
  · exact (exists_letter_Z hi 0).imp fun _ h ↦ h.2.2
  · exact (exists_letter_B hi).imp fun _ h ↦ h.2.2

/-! ### Consecutive letters -/

/-- A relation holds between consecutive letters of the sequence of blocks. -/
abbrev Consecutive (R : OrderBlock → OrderBlock → Prop) (A N Z B : List OrderBlock) : Prop :=
  (A ++ N ++ N.take 1).IsChain R ∧ (Z ++ Z.take 1).IsChain R ∧ B.IsChain R

private theorem letter_zero {x : WordIndex A N Z B} (h : x.part = 0) {i : ℕ} (hx : x.num = i)
    (hi : i < (A ++ N ++ N.take 1).length) : letter x = (A ++ N ++ N.take 1)[i] := by
  rw [letter, ite_eq_left h, hx]
  simp only [List.length_append, List.length_take] at hi
  by_cases h₁ : i < A.length
  · simp [h₁]
  · rw [ite_eq_right (by omega)]
    by_cases h₂ : i < A.length + N.length
    · have e : ((i : ℤ) - A.length) % N.length = i - A.length :=
        Int.emod_eq_of_lt (by omega) (by omega)
      have e' : ((i : ℤ) - A.length).toNat = i - A.length := by omega
      have h₃ : i - A.length < N.length := by omega
      rw [e, e']
      simp [List.getElem_append, h₁, h₃]
    · have hiN : i = A.length + N.length := by omega
      subst hiN
      have hN : 0 < N.length := by omega
      simp [hN]

private theorem letter_mid {x : WordIndex A N Z B} (h : x.part = 1) {i : ℕ} (hx : x.num = i)
    (hi : i < (Z ++ Z.take 1).length) : letter x = (Z ++ Z.take 1)[i] := by
  rw [letter, ite_eq_right (by omega), ite_eq_left h, hx]
  simp only [List.length_append, List.length_take] at hi
  by_cases h₂ : i < Z.length
  · have e : (i : ℤ) % Z.length = i := Int.emod_eq_of_lt (by omega) (by omega)
    rw [e]
    simp [h₂]
  · have hiN : i = Z.length := by omega
    subst hiN
    have hN : 0 < Z.length := by omega
    simp [hN]

theorem consecutive {R : OrderBlock → OrderBlock → Prop} (hR : Consecutive R A N Z B)
    {x y : WordIndex A N Z B} (h : x.part = y.part) (h' : y.num = x.num + 1) :
    R (letter x) (letter y) := by
  rcases x.prop with ⟨hx, hx₀, hx'⟩ | ⟨hx, hZ⟩ | ⟨hx, hx₀, hx'⟩
  · have hy := y.prop
    by_cases h₁ : y.num < A.length
    · have h₂ : x.num.toNat + 1 < (A ++ N ++ N.take 1).length := by simp; omega
      have := List.isChain_iff_getElem.1 hR.1 _ h₂
      rwa [← letter_zero hx (by omega), ← letter_zero (h ▸ hx) (by omega)] at this
    · have hN : N ≠ [] := by
        rcases hy with hy | hy | hy
        · exact hy.2.2.resolve_left h₁
        · omega
        · omega
      have hl : 0 < N.length := List.length_pos_iff.2 hN
      have hl' : (0 : ℤ) < N.length := by exact_mod_cast hl
      by_cases h₂ : x.num < A.length
      · have h₂ : x.num.toNat + 1 < (A ++ N ++ N.take 1).length := by simp; omega
        have := List.isChain_iff_getElem.1 hR.1 _ h₂
        rwa [← letter_zero hx (by omega), ← letter_zero (h ▸ hx) (by omega)] at this
      · have e₁ := Int.emod_nonneg (x.num - A.length) hl'.ne'
        have e₂ := Int.emod_lt_of_pos (x.num - A.length) hl'
        let i : ℕ := A.length + ((x.num - A.length) % N.length).toNat
        have hi : i + 1 < (A ++ N ++ N.take 1).length := by simp [i]; omega
        let x' : WordIndex A N Z B := mk 0 i (.inl ⟨rfl, by omega, .inr hN⟩)
        let y' : WordIndex A N Z B := mk 0 (i + 1) (.inl ⟨rfl, by omega, .inr hN⟩)
        have hx'' : letter x = letter x' := by
          rw [letter, ite_eq_left hx, ite_eq_right h₂, letter, ite_eq_left (part_mk _ _ _),
            ite_eq_right (by simp only [x', num_mk]; omega)]
          congr 2
          rw [show x'.num - A.length = (x.num - A.length) % N.length by
            simp only [x', num_mk]; omega, Int.emod_emod]
        have hy'' : letter y = letter y' := by
          rw [letter, ite_eq_left (h ▸ hx), ite_eq_right h₁, letter, ite_eq_left (part_mk _ _ _),
            ite_eq_right (by simp only [y', num_mk]; omega)]
          congr 2
          rw [show y'.num - A.length = (x.num - A.length) % N.length + 1 by
            simp only [y', num_mk]; omega, Int.emod_add_emod, h']
          congr 1
          ring
        have := List.isChain_iff_getElem.1 hR.1 _ hi
        rw [hx'', hy'']
        rwa [← letter_zero (x := x') rfl rfl, ← letter_zero (x := y') rfl (by simp [y'])] at this
  · have hl : 0 < Z.length := List.length_pos_iff.2 hZ
    have hl' : (0 : ℤ) < Z.length := by exact_mod_cast hl
    have e₁ := Int.emod_nonneg x.num hl'.ne'
    have e₂ := Int.emod_lt_of_pos x.num hl'
    let i : ℕ := (x.num % Z.length).toNat
    have hi : i + 1 < (Z ++ Z.take 1).length := by simp [i]; omega
    let x' : WordIndex A N Z B := mk 1 i (.inr (.inl ⟨rfl, hZ⟩))
    let y' : WordIndex A N Z B := mk 1 (i + 1) (.inr (.inl ⟨rfl, hZ⟩))
    have hx'' : letter x = letter x' := by
      rw [letter, ite_eq_right (by omega), ite_eq_left hx, letter, ite_eq_right (by simp [x']),
        ite_eq_left (part_mk _ _ _)]
      congr 2
      rw [show x'.num = x.num % Z.length by simp only [x', num_mk]; omega, Int.emod_emod]
    have hy'' : letter y = letter y' := by
      rw [letter, ite_eq_right (by omega), ite_eq_left (h ▸ hx), letter,
        ite_eq_right (by simp [y']), ite_eq_left (part_mk _ _ _)]
      congr 2
      rw [show y'.num = x.num % Z.length + 1 by simp only [y', num_mk]; omega,
        Int.emod_add_emod, h']
    have := List.isChain_iff_getElem.1 hR.2.1 _ hi
    rw [hx'', hy'']
    rwa [← letter_mid (x := x') rfl rfl, ← letter_mid (x := y') rfl (by simp [y'])] at this
  · have hy := y.prop
    have h₂ : x.num.toNat + 1 < B.length := by omega
    have := List.isChain_iff_getElem.1 hR.2.2 _ h₂
    rw [letter, ite_eq_right (by omega), ite_eq_right (by omega), letter,
      ite_eq_right (by omega), ite_eq_right (by omega),
      show y.num.toNat = x.num.toNat + 1 by omega]
    simpa [h₂, (Nat.lt_succ_self _).trans h₂] using this

/-- A failure of a relation between consecutive letters of the first three words occurs at
consecutive positions. -/
theorem exists_not_consecutive {R : OrderBlock → OrderBlock → Prop}
    (hR : ¬((A ++ N ++ N.take 1).IsChain R ∧ (Z ++ Z.take 1).IsChain R)) :
    ∃ x y : WordIndex A N Z B, x.part = y.part ∧ y.num = x.num + 1 ∧
      ¬R (letter x) (letter y) := by
  rw [not_and_or, List.isChain_iff_getElem, List.isChain_iff_getElem] at hR
  push Not at hR
  rcases hR with ⟨i, hi, h⟩ | ⟨i, hi, h⟩
  · have hi' := hi
    simp only [List.length_append, List.length_take] at hi'
    have hN : (i + 1 : ℤ) < A.length ∨ N ≠ [] := by
      by_cases hN : N = []
      · subst hN
        simp only [List.length_nil] at hi'
        omega
      · exact .inr hN
    refine ⟨mk 0 i (.inl ⟨rfl, by omega, hN.imp (by omega) id⟩),
      mk 0 (i + 1) (.inl ⟨rfl, by omega, hN⟩), rfl, rfl, ?_⟩
    rwa [letter_zero (i := i) rfl rfl (by omega), letter_zero (i := i + 1) rfl (by simp) hi]
  · have hZ : Z ≠ [] := by
      rintro rfl
      simp at hi
    refine ⟨mk 1 i (.inr (.inl ⟨rfl, hZ⟩)), mk 1 (i + 1) (.inr (.inl ⟨rfl, hZ⟩)), rfl, rfl, ?_⟩
    rwa [letter_mid (i := i) rfl rfl (by omega), letter_mid (i := i + 1) rfl (by simp) hi]

/-- Only finitely many positions remain when `N` is used once and `Z` is used once. -/
theorem finite_bounded : {x : WordIndex A N Z B | (x.part = 0 → x.num < A.length) ∧
    (x.part = 1 → 0 ≤ x.num ∧ x.num < Z.length)}.Finite := by
  refine Set.Finite.of_finite_image (f := fun x ↦ (x.part, x.num)) ?_ fun x _ y _ h ↦
    ext (congrArg Prod.fst h) (congrArg Prod.snd h)
  refine ((finite_Icc (0 : ℤ) 2).prod (finite_Icc (0 : ℤ) (A.length + Z.length + B.length))).subset
    ?_
  rintro _ ⟨x, ⟨h₀, h₁⟩, rfl⟩
  have := x.prop
  simp only [mem_prod, mem_Icc]
  omega

theorem part_eq_one_of_ne {x : WordIndex A N Z B}
    (h : letter x ∉ A ++ N ++ B) : x.part = 1 := by
  simp only [List.mem_append, not_or] at h
  rcases x.prop with h' | h' | h'
  · by_cases hx : x.num < A.length
    · exact (h.1.1 (letter_zero_lt h'.1 hx)).elim
    · exact (h.1.2 (letter_zero_ge h'.1 hx)).elim
  · exact h'.1
  · exact (h.2 (letter_two h'.1)).elim

theorem exists_of_mem_ends {b : OrderBlock} (h : b ∈ A ++ N ++ B) :
    ∃ x : WordIndex A N Z B, x.part ≠ 1 ∧ letter x = b := by
  simp only [List.mem_append] at h
  rcases h with (h | h) | h <;> obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem h
  · exact (exists_letter_A hi).imp fun _ h ↦ ⟨by omega, h.2.2⟩
  · exact (exists_letter_N hi 0).imp fun _ h ↦ ⟨by omega, h.2.2⟩
  · exact (exists_letter_B hi).imp fun _ h ↦ ⟨by omega, h.2.2⟩

theorem exists_of_mem_Z {b : OrderBlock} (h : b ∈ Z) :
    ∃ x : WordIndex A N Z B, x.part = 1 ∧ letter x = b := by
  obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem h
  exact (exists_letter_Z hi 0).imp fun _ h ↦ ⟨h.1, h.2.2⟩

/-- Every letter other than the first occurs at a position that is not the least. -/
theorem exists_not_isMin (hB : N = [] → Z = [] → B = []) {b : OrderBlock}
    (h : b ∈ A.tail ++ N ++ Z ++ B) :
    ∃ x y : WordIndex A N Z B, y < x ∧ letter x = b := by
  simp only [List.mem_append] at h
  rcases h with ((h | h) | h) | h <;> obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem h
  · rw [List.length_tail] at hi
    obtain ⟨x, hx, hx', hx''⟩ :=
      exists_letter_A (N := N) (Z := Z) (B := B) (show i + 1 < A.length by omega)
    refine ⟨x, mk 0 0 (.inl ⟨rfl, le_rfl, .inl (by omega)⟩), lt_iff.2 (.inr ⟨hx.symm, ?_⟩), ?_⟩
    · simp only [num_mk]
      omega
    · simp [hx'']
  · obtain ⟨x, hx, hx', hx''⟩ := exists_letter_N (A := A) (Z := Z) (B := B) hi 1
    refine ⟨x, mk 0 0 (.inl ⟨rfl, le_rfl, .inr ?_⟩), lt_iff.2 (.inr ⟨hx.symm, ?_⟩), hx''⟩
    · rintro rfl
      simp at hi
    · simp only [num_mk]
      omega
  · obtain ⟨x, hx, hx', hx''⟩ := exists_letter_Z (A := A) (N := N) (B := B) hi 0
    refine ⟨x, mk 1 (x.num - 1) (.inr (.inl ⟨rfl, ?_⟩)), lt_iff.2 (.inr ⟨hx.symm, ?_⟩), hx''⟩
    · rintro rfl
      simp at hi
    · simp
  · obtain ⟨x, hx, hx', hx''⟩ := exists_letter_B (A := A) (N := N) (Z := Z) hi
    by_cases hN : N = []
    · have hZ : Z ≠ [] := fun hZ ↦ by simp [hB hN hZ] at hi
      exact ⟨x, mk 1 0 (.inr (.inl ⟨rfl, hZ⟩)), lt_iff.2 (.inl (by simp [hx])), hx''⟩
    · exact ⟨x, mk 0 0 (.inl ⟨rfl, le_rfl, .inr hN⟩), lt_iff.2 (.inl (by simp [hx])), hx''⟩

/-- The number of a position in the word `A ++ B`. -/
private theorem getElem_outer {x : WordIndex A N Z B} (h₁ : x.part ≠ 1)
    (h₀ : x.part = 0 → x.num < A.length) :
    ∃ i, ∃ hi : i < (A ++ B).length, (A ++ B)[i] = letter x ∧
      (i : ℤ) = if x.part = 0 then x.num else A.length + x.num := by
  rcases x.prop with ⟨h, h', -⟩ | h | ⟨h, h', h''⟩
  · have := h₀ h
    have h₂ : x.num.toNat < A.length := by omega
    refine ⟨x.num.toNat, by simp; omega, ?_, by simp [h, h']⟩
    simp [letter, h, this, h₂]
  · exact (h₁ h.1).elim
  · have h₂ : x.num.toNat < B.length := by omega
    refine ⟨A.length + x.num.toNat, by simp; omega, ?_, by simp [h]; omega⟩
    simp [letter, h, h₂]

theorem eq_of_count_le_one {b : OrderBlock} (hb : (A ++ B).count b ≤ 1) {x y : WordIndex A N Z B}
    (hx : x.part ≠ 1) (hx₀ : x.part = 0 → x.num < A.length) (hxb : letter x = b)
    (hy : y.part ≠ 1) (hy₀ : y.part = 0 → y.num < A.length) (hyb : letter y = b) : x = y := by
  obtain ⟨i, hi, hix, hi'⟩ := getElem_outer hx hx₀
  obtain ⟨j, hj, hjy, hj'⟩ := getElem_outer hy hy₀
  have hij : i = j := by
    by_contra hne
    have : 2 ≤ (A ++ B).count b := by
      rw [← List.duplicate_iff_two_le_count, List.duplicate_iff_exists_distinct_get]
      rcases lt_or_gt_of_ne hne with h | h
      · exact ⟨⟨i, hi⟩, ⟨j, hj⟩, h, by simp [hix, hxb], by simp [hjy, hyb]⟩
      · exact ⟨⟨j, hj⟩, ⟨i, hi⟩, h, by simp [hjy, hyb], by simp [hix, hxb]⟩
    omega
  have hxp := x.prop
  have hyp := y.prop
  split_ifs at hi' hj' <;> exact ext (by omega) (by omega)

theorem exists_ne_of_two_le_count {b : OrderBlock} (hb : 2 ≤ (A ++ B).count b) :
    ∃ x y : WordIndex A N Z B, x ≠ y ∧ letter x = b ∧ letter y = b := by
  have pos (i : ℕ) (hi : i < (A ++ B).length) : ∃ x : WordIndex A N Z B,
      letter x = (A ++ B)[i] ∧ (x.part = 0 ∧ x.num = i ∨ x.part = 2 ∧ x.num = i - A.length) := by
    by_cases h : i < A.length
    · obtain ⟨x, h₁, h₂, h₃⟩ := exists_letter_A (N := N) (Z := Z) (B := B) h
      exact ⟨x, by simp [h₃, h], .inl ⟨h₁, h₂⟩⟩
    · have h' : i - A.length < B.length := by simp at hi; omega
      obtain ⟨x, h₁, h₂, h₃⟩ := exists_letter_B (A := A) (N := N) (Z := Z) h'
      exact ⟨x, by simp [h₃, List.getElem_append, h], .inr ⟨h₁, by omega⟩⟩
  rw [← List.duplicate_iff_two_le_count, List.duplicate_iff_exists_distinct_get] at hb
  obtain ⟨⟨i, hi⟩, ⟨j, hj⟩, hij, h₁, h₂⟩ := hb
  obtain ⟨x, hx, hx'⟩ := pos i hi
  obtain ⟨y, hy, hy'⟩ := pos j hj
  refine ⟨x, y, ?_, hx.trans h₁.symm, hy.trans h₂.symm⟩
  rintro rfl
  have : i < j := hij
  omega

end WordIndex

/-- The ordered sum of the blocks that read `A`, then `N` repeated in the order type of the natural
numbers, then `Z` repeated in the order type of the integers, then `B`. -/
abbrev WordSum (A N Z B : List OrderBlock) : Type :=
  BlockSum (WordIndex.letter (A := A) (N := N) (Z := Z) (B := B))

namespace WordSum

open WordIndex

variable {A N Z B : List OrderBlock}

/-! ### Conditions on the words -/

/-- No block with a greatest element is followed immediately by a block with a least element, and
a finite sequence of blocks is written in the first word. -/
abbrev Reduced (A N Z B : List OrderBlock) : Prop :=
  Consecutive (fun x y ↦ ¬(x.hasMax = true ∧ y.hasMin = true)) A N Z B ∧
    (N = [] → Z = [] → B = [])

/-- There is a first block, and it has a least element. -/
abbrev Least (A N : List OrderBlock) : Prop := ∃ b ∈ (A ++ N).head?, b.hasMin = true

/-- There is a block, and there is no first block with a least element. -/
abbrev NoLeast (A N Z : List OrderBlock) : Prop :=
  A ++ N ++ Z ≠ [] ∧ ∀ b ∈ (A ++ N).head?, b.hasMin = false

/-- The word whose last letter is the last block. -/
abbrev final (A N Z B : List OrderBlock) : List OrderBlock :=
  if N = [] ∧ Z = [] ∧ B = [] then A else B

/-- There is a last block, and it has a greatest element. -/
abbrev Greatest (A N Z B : List OrderBlock) : Prop :=
  ∃ b ∈ (final A N Z B).getLast?, b.hasMax = true

/-- There is no last block with a greatest element. -/
abbrev NoGreatest (A N Z B : List OrderBlock) : Prop :=
  ∀ b ∈ (final A N Z B).getLast?, b.hasMax = false

/-- Every nonempty set of points has a least upper bound, and there is a least point. -/
abbrev Complete (A N Z B : List OrderBlock) : Prop :=
  Consecutive (fun x y ↦ x.hasMax = true ∨ y.hasMin = true) A N Z B ∧ Least A N ∧
    Greatest A N Z B ∧ (∀ b ∈ B.head?, b.hasMin = true) ∧
    (Z ≠ [] → N = [] ∧ ∀ b ∈ A.getLast?, b.hasMax = true) ∧ (N = [] → Z = [] → B = [])

theorem separated (h : Reduced A N Z B) :
    BlockSum.Separated (letter (A := A) (N := N) (Z := Z) (B := B)) := by
  intro x y hxy hx hy
  have hxp := x.prop
  have hyp := y.prop
  by_cases hp : x.part = y.part
  · have hn : x.num < y.num := by have := lt_iff.1 hxy; omega
    by_cases hs : y.num = x.num + 1
    · exact (consecutive h.1 hp hs ⟨hx, hy⟩).elim
    · refine ⟨mk x.part (x.num + 1) ?_, lt_iff.2 (.inr ⟨rfl, lt_add_one _⟩),
        lt_iff.2 (.inr ⟨hp, show x.num + 1 < y.num by omega⟩)⟩
      rcases hyp with ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂, h₃⟩
      · exact .inl ⟨by omega, by omega, h₃.imp (by omega) id⟩
      · exact .inr (.inl ⟨by omega, h₂⟩)
      · exact .inr (.inr ⟨by omega, by omega, by omega⟩)
  · have hp' : x.part < y.part := by have := lt_iff.1 hxy; omega
    by_cases hy₁ : y.part = 1
    · have hZ : Z ≠ [] := by
        rcases hyp with h | h | h
        · omega
        · exact h.2
        · omega
      exact ⟨mk 1 (y.num - 1) (.inr (.inl ⟨rfl, hZ⟩)), lt_iff.2 (.inl (by simp; omega)),
        lt_iff.2 (.inr ⟨by simp [hy₁], by simp⟩)⟩
    · by_cases hZ : Z = []
      · have hx₀ : x.part = 0 := by
          rcases hxp with h | h | h
          · exact h.1
          · exact (h.2 hZ).elim
          · omega
        have hB : B ≠ [] := by
          rintro rfl
          simp at hyp
          omega
        have hN : N ≠ [] := fun hN ↦ hB (h.2 hN hZ)
        exact ⟨mk 0 (x.num + 1) (.inl ⟨rfl, by omega, .inr hN⟩),
          lt_iff.2 (.inr ⟨by simp [hx₀], by simp⟩), lt_iff.2 (.inl (by simp; omega))⟩
      · by_cases hx₁ : x.part = 1
        · exact ⟨mk 1 (x.num + 1) (.inr (.inl ⟨rfl, hZ⟩)),
            lt_iff.2 (.inr ⟨by simp [hx₁], by simp⟩), lt_iff.2 (.inl (by simp; omega))⟩
        · exact ⟨mk 1 0 (.inr (.inl ⟨rfl, hZ⟩)), lt_iff.2 (.inl (by simp; omega)),
            lt_iff.2 (.inl (by simp; omega))⟩

/-- Some word is repeated, or some block is infinite. -/
abbrev HasInfinite (A N Z B : List OrderBlock) : Prop :=
  N ≠ [] ∨ Z ≠ [] ∨ ∃ b ∈ A ++ N ++ Z ++ B, b ≠ .point

theorem infinite (h : HasInfinite A N Z B) : Infinite (WordSum A N Z B) := by
  rcases h with h | h | ⟨b, hb, hb'⟩
  · refine Infinite.of_injective (fun n : ℕ ↦ BlockSum.mk
      (mk (A := A) (N := N) (Z := Z) (B := B) 0 n (.inl ⟨rfl, by omega, .inr h⟩)) 0
      (OrderBlock.mem_zero _)) fun m n hmn ↦ ?_
    have : (m : ℤ) = n := congrArg (fun x : WordSum A N Z B ↦ x.idx.num) hmn
    omega
  · refine Infinite.of_injective (fun n : ℕ ↦ BlockSum.mk
      (mk (A := A) (N := N) (Z := Z) (B := B) 1 n (.inr (.inl ⟨rfl, h⟩))) 0
      (OrderBlock.mem_zero _)) fun m n hmn ↦ ?_
    have : (m : ℤ) = n := congrArg (fun x : WordSum A N Z B ↦ x.idx.num) hmn
    omega
  · obtain ⟨x, rfl⟩ := exists_of_mem hb
    by_cases hx : (letter x).hasMax = true
    · have hm (n : ℕ) : (letter x).Mem (-n) := by
        revert hx hb'
        cases letter x <;> simp [OrderBlock.Mem, OrderBlock.hasMax]
      refine Infinite.of_injective (fun n : ℕ ↦ BlockSum.mk x (-n) (hm n)) fun m n hmn ↦ ?_
      have : -(m : ℤ) = -n := congrArg BlockSum.pos hmn
      omega
    · have hm (n : ℕ) : (letter x).Mem n := by
        revert hx
        cases letter x <;> simp [OrderBlock.Mem, OrderBlock.hasMax]
      refine Infinite.of_injective (fun n : ℕ ↦ BlockSum.mk x n (hm n)) fun m n hmn ↦ ?_
      have : (m : ℤ) = n := congrArg BlockSum.pos hmn
      omega

theorem not_finite (h : HasInfinite A N Z B) : ¬Finite (WordSum A N Z B) :=
  not_finite_iff_infinite.2 (infinite h)

theorem nontrivial (h : HasInfinite A N Z B) : Nontrivial (WordSum A N Z B) :=
  have := infinite h
  inferInstance

theorem nonempty (h : HasInfinite A N Z B) : Nonempty (WordSum A N Z B) :=
  have := infinite h
  inferInstance

/-! ### The order -/

private theorem letter_first {x : WordIndex A N Z B} (h : x.part = 0) (h' : x.num = 0) :
    letter x ∈ (A ++ N).head? := by
  cases A with
  | nil =>
    cases N with
    | nil => have := x.prop; simp at this; omega
    | cons b N => simp [letter, h, h']
  | cons a A => simp [letter, h, h']

theorem compactSpace (h : Least A N) : CompactSpace (WordSum A N Z B) := by
  obtain ⟨b, hb, hb'⟩ := h
  have hne : A ++ N ≠ [] := by
    intro h
    simp [h] at hb
  let x : WordIndex A N Z B := mk 0 0 (.inl ⟨rfl, le_rfl, by
    by_cases hA : A = []
    · exact .inr fun hN ↦ hne (by simp [hA, hN])
    · exact .inl (by exact_mod_cast List.length_pos_iff.2 hA)⟩)
  refine BlockSum.compactSpace (i := x) (fun y ↦ le_iff.2 ?_) ?_
  · have := y.prop
    simp only [x, part_mk, num_mk]
    omega
  · have := letter_first (x := x) rfl rfl
    rwa [Option.mem_unique this hb]

theorem not_compactSpace (h : NoLeast A N Z) : ¬CompactSpace (WordSum A N Z B) := by
  obtain ⟨b, hb⟩ := List.exists_mem_of_ne_nil _ h.1
  obtain ⟨x, -⟩ := exists_of_mem (A := A) (N := N) (Z := Z) (B := B)
    (List.mem_append_left _ hb)
  have : Nonempty (WordIndex A N Z B) := ⟨x⟩
  refine BlockSum.not_compactSpace fun i hi ↦ ?_
  by_cases hAN : A ++ N = []
  · have hZ : Z ≠ [] := by simpa [hAN] using h.1
    have h₁ := le_iff.1 (hi (mk 1 (i.num - 1) (.inr (.inl ⟨rfl, hZ⟩))))
    have := i.prop
    obtain ⟨rfl, rfl⟩ := List.append_eq_nil_iff.1 hAN
    simp only [part_mk, num_mk, List.length_nil, ne_eq, not_true_eq_false, or_false] at this h₁
    exfalso
    omega
  · have h₁ := le_iff.1 (hi (mk 0 0 (.inl ⟨rfl, le_rfl, by
      by_cases hA : A = []
      · exact .inr fun hN ↦ hAN (by simp [hA, hN])
      · exact .inl (by exact_mod_cast List.length_pos_iff.2 hA)⟩)))
    have := i.prop
    simp only [part_mk, num_mk] at h₁
    exact h.2 _ (letter_first (by omega) (by omega))

private theorem letter_last {x : WordIndex A N Z B} (hx : IsTop x) :
    letter x ∈ (final A N Z B).getLast? := by
  have hxp := x.prop
  by_cases hB : B = []
  · have hZ : Z = [] := by
      by_contra hZ
      have := le_iff.1 (hx (mk 1 (x.num + 1) (.inr (.inl ⟨rfl, hZ⟩))))
      subst hB
      simp only [part_mk, num_mk, List.length_nil] at this hxp
      omega
    have hN : N = [] := by
      by_contra hN
      have := le_iff.1 (hx (mk 0 (max x.num 0 + 1) (.inl ⟨rfl, by omega, .inr hN⟩)))
      subst hB
      subst hZ
      simp only [part_mk, num_mk, List.length_nil, ne_eq, not_true_eq_false,
      and_false, false_or] at this hxp
      omega
    subst hB
    subst hZ
    subst hN
    simp only [List.length_nil, ne_eq, not_true_eq_false, or_false, and_false, false_or] at hxp
    have hx₀ : x.part = 0 ∧ 0 ≤ x.num ∧ x.num < A.length := by omega
    have := le_iff.1 (hx (mk 0 (A.length - 1) (.inl ⟨rfl, by omega, .inl (by omega)⟩)))
    simp only [part_mk, num_mk] at this
    have e : x.num.toNat = A.length - 1 := by omega
    have hl : A.length - 1 < A.length := by omega
    simp [letter, final, hx₀, e, List.getLast?_eq_getElem?, hl]
  · have hl : 0 < B.length := List.length_pos_iff.2 hB
    have := le_iff.1 (hx (mk 2 (B.length - 1) (.inr (.inr ⟨rfl, by omega, by omega⟩))))
    simp only [part_mk, num_mk] at this
    have hx₂ : x.part = 2 := by omega
    have e : x.num.toNat = B.length - 1 := by omega
    have hl : B.length - 1 < B.length := by omega
    simp [letter, final, hx₂, e, List.getLast?_eq_getElem?, hl, hB]

private theorem exists_isTop (h : (final A N Z B).getLast? ≠ none) :
    ∃ x : WordIndex A N Z B, IsTop x := by
  by_cases hB : B = []
  · have hNZ : N = [] ∧ Z = [] := by
      by_contra hNZ
      refine h ?_
      rw [final, ite_eq_right fun h' ↦ hNZ ⟨h'.1, h'.2.1⟩, hB]
      rfl
    obtain ⟨rfl, rfl⟩ := hNZ
    subst hB
    have hl : 0 < A.length := by
      refine List.length_pos_iff.2 fun hA ↦ h ?_
      simp [hA]
    refine ⟨mk 0 (A.length - 1) (.inl ⟨rfl, by omega, .inl (by omega)⟩), fun y ↦ le_iff.2 ?_⟩
    have := y.prop
    simp only [part_mk, num_mk, List.length_nil, ne_eq, not_true_eq_false, or_false,
      and_false, false_or] at this ⊢
    omega
  · have hl : 0 < B.length := List.length_pos_iff.2 hB
    refine ⟨mk 2 (B.length - 1) (.inr (.inr ⟨rfl, by omega, by omega⟩)), fun y ↦ le_iff.2 ?_⟩
    have := y.prop
    simp only [part_mk, num_mk]
    omega

theorem hasGenericPoint (h : Greatest A N Z B) : HasGenericPoint (WordSum A N Z B) := by
  obtain ⟨b, hb, hb'⟩ := h
  obtain ⟨x, hx⟩ := exists_isTop (A := A) (N := N) (Z := Z) (B := B) (by simp [Option.mem_def.1 hb])
  exact BlockSum.hasGenericPoint hx (by rwa [Option.mem_unique (letter_last hx) hb])

theorem not_hasGenericPoint (h : NoGreatest A N Z B) : ¬HasGenericPoint (WordSum A N Z B) :=
  BlockSum.not_hasGenericPoint fun _ hi ↦ h _ (letter_last hi)

theorem scottTopologySpace (h : ∀ b ∈ A.tail ++ N ++ Z ++ B, b.hasMin = false) :
    ScottTopologySpace (WordSum A N Z B) := by
  refine BlockSum.scottTopologySpace fun i hi y hy ↦ ?_
  simp only [List.mem_append] at h
  have hi' (h' : letter i ∈ N ∨ letter i ∈ Z ∨ letter i ∈ B ∨ letter i ∈ A.tail) : False := by
    have := h (letter i) (by tauto)
    simp [hi] at this
  have h₀ : i.part = 0 := by
    rcases i.prop with h | h | h
    · exact h.1
    · exact (hi' (.inr (.inl (letter_one h.1)))).elim
    · exact (hi' (.inr (.inr (.inl (letter_two h.1))))).elim
  have h₁ : i.num < A.length := by
    by_contra h₁
    exact hi' (.inl (letter_zero_ge h₀ h₁))
  have h₂ : i.num = 0 := by
    by_contra h₂
    have hip := i.prop
    refine hi' (.inr (.inr (.inr ?_)))
    obtain ⟨n, hn⟩ : ∃ n : ℕ, i.num = n + 1 := ⟨(i.num - 1).toNat, by omega⟩
    have e : ((n : ℤ) + 1).toNat = n + 1 := by omega
    have hl : n < A.tail.length := by rw [List.length_tail]; omega
    have hl' : n + 1 < A.length := by omega
    have : letter i = A.tail[n] := by
      rw [letter, ite_eq_left h₀, ite_eq_left h₁, hn, e]
      simp [hl']
    rw [this]
    exact List.getElem_mem _
  have hyp := y.prop
  have := le_iff.1 hy
  exact le_iff.2 (by omega)

theorem not_scottTopologySpace (hr : Reduced A N Z B)
    (h : ∃ b ∈ A.tail ++ N ++ Z ++ B, b.hasMin = true) :
    ¬ScottTopologySpace (WordSum A N Z B) := by
  obtain ⟨b, hb, hb'⟩ := h
  obtain ⟨x, y, hyx, rfl⟩ := exists_not_isMin hr.2 hb
  exact BlockSum.not_scottTopologySpace (separated hr) hb' (not_isMin_iff.2 ⟨y, hyx⟩)

theorem not_anticompactSpace (hr : Reduced A N Z B) (h : .down ∈ A.tail ++ N ++ Z ++ B) :
    ¬AnticompactSpace (WordSum A N Z B) := by
  obtain ⟨x, y, hyx, hx⟩ := exists_not_isMin hr.2 h
  exact BlockSum.not_anticompactSpace hyx hx

theorem noetherianSpace (h : Z = [] ∧ ∀ b ∈ A ++ N ++ B, b.hasMin = true) :
    TopologicalSpace.NoetherianSpace (WordSum A N Z B) := by
  obtain ⟨rfl, h⟩ := h
  have : StrictMono fun x : WordIndex A N [] B ↦ toLex (x.part.toNat, x.num.toNat) :=
    fun x y hxy ↦ by
      have h₁ := lt_iff.1 hxy
      have h₂ := x.prop
      have h₃ := y.prop
      simp only [ne_eq, not_true_eq_false, and_false, false_or] at h₂ h₃
      refine Prod.Lex.lt_iff.2 ?_
      simp only [ofLex_toLex]
      omega
  have := this.wellFoundedLT
  exact BlockSum.noetherianSpace fun x ↦ h _ (by simpa using letter_mem x)

theorem not_noetherianSpace (h : Z ≠ [] ∨ ∃ b ∈ A ++ N ++ Z ++ B, b.hasMin = false) :
    ¬TopologicalSpace.NoetherianSpace (WordSum A N Z B) := by
  rcases h with h | ⟨b, hb, hb'⟩
  · refine BlockSum.not_noetherianSpace_of_index fun _ ↦ ?_
    exact not_strictAnti_of_wellFoundedLT
      (fun n : ℕ ↦ mk (A := A) (N := N) (Z := Z) (B := B) 1 (-n) (.inr (.inl ⟨rfl, h⟩)))
      fun m n hmn ↦ lt_iff.2 (.inr ⟨rfl, by simpa using hmn⟩)
  · obtain ⟨x, rfl⟩ := exists_of_mem hb
    exact BlockSum.not_noetherianSpace_of_block hb'

theorem quasiSober (h : N = [] ∧ Z = [] ∧ ∀ b ∈ A ++ B, b.hasMax = true) :
    QuasiSober (WordSum A N Z B) := by
  obtain ⟨rfl, rfl, h⟩ := h
  have : Finite (WordIndex A [] [] B) := by
    refine Set.finite_univ_iff.1 (finite_bounded.subset fun x _ ↦ ?_)
    have := x.prop
    simp only [ne_eq, not_true_eq_false, and_false, false_or, or_false] at this
    exact ⟨by omega, by omega⟩
  exact BlockSum.quasiSober fun x ↦ h _ (by simpa using letter_mem x)

theorem not_quasiSober (h : N ≠ [] ∨ Z ≠ [] ∨ ∃ b ∈ A ++ N ++ Z ++ B, b.hasMax = false) :
    ¬QuasiSober (WordSum A N Z B) := by
  rcases h with h | h | ⟨b, hb, hb'⟩
  · refine BlockSum.not_quasiSober_of_index fun _ ↦ ?_
    exact not_strictMono_of_wellFoundedGT
      (fun n : ℕ ↦ mk (A := A) (N := N) (Z := Z) (B := B) 0 n (.inl ⟨rfl, by omega, .inr h⟩))
      fun m n hmn ↦ lt_iff.2 (.inr ⟨rfl, by simpa using hmn⟩)
  · refine BlockSum.not_quasiSober_of_index fun _ ↦ ?_
    exact not_strictMono_of_wellFoundedGT
      (fun n : ℕ ↦ mk (A := A) (N := N) (Z := Z) (B := B) 1 n (.inr (.inl ⟨rfl, h⟩)))
      fun m n hmn ↦ lt_iff.2 (.inr ⟨rfl, by simpa using hmn⟩)
  · obtain ⟨x, rfl⟩ := exists_of_mem hb
    exact BlockSum.not_quasiSober_of_block hb'

/-! ### Fixed points of continuous maps -/

theorem not_fixedPointProperty (h : ¬((A ++ N ++ N.take 1).IsChain
      (fun x y ↦ x.hasMax = true ∨ y.hasMin = true) ∧
    (Z ++ Z.take 1).IsChain fun x y ↦ x.hasMax = true ∨ y.hasMin = true)) :
    ¬FixedPointProperty (WordSum A N Z B) := by
  obtain ⟨x, y, hp, hn, hxy⟩ := exists_not_consecutive (B := B) h
  simp only [not_or, Bool.not_eq_true] at hxy
  refine BlockSum.not_fixedPointProperty (J := Iic x) (IsLowerSet.Iic x) (fun j hj ↦ ?_)
    fun j hj ↦ ?_
  · rw [hj.unique isGreatest_Iic]
    exact hxy.1
  · have : IsLeast (Iic x)ᶜ y := by
      refine ⟨not_le.2 (lt_iff.2 (.inr ⟨hp, by omega⟩)), fun z hz ↦ ?_⟩
      have := lt_iff.1 (not_le.1 hz)
      exact le_iff.2 (by omega)
    rw [hj.unique this]
    exact hxy.2

theorem fixedPointProperty (h : Complete A N Z B) : FixedPointProperty (WordSum A N Z B) := by
  obtain ⟨hc, ⟨b, hb, hb'⟩, ⟨t, ht, ht'⟩, hB, hZ, hfin⟩ := h
  obtain ⟨top, htop⟩ := exists_isTop (A := A) (N := N) (Z := Z) (B := B)
    (by simp [Option.mem_def.1 ht])
  have htop' : (letter top).hasMax = true := by rwa [Option.mem_unique (letter_last htop) ht]
  have hne : A ++ N ≠ [] := by
    intro h
    simp [h] at hb
  have hpos : (0 : ℤ) < A.length ∨ N ≠ [] := by
    by_cases hA : A = []
    · exact .inr fun hN ↦ hne (by simp [hA, hN])
    · exact .inl (by exact_mod_cast List.length_pos_iff.2 hA)
  let bot : WordIndex A N Z B := mk 0 0 (.inl ⟨rfl, le_rfl, hpos⟩)
  have hbot : IsBot bot := fun y ↦ le_iff.2 (by
    have := y.prop
    simp only [bot, part_mk, num_mk]
    omega)
  refine BlockSum.fixedPointProperty hbot
    (by rwa [Option.mem_unique (letter_first (x := bot) rfl rfl) hb]) fun J hJ hJne ↦ ?_
  -- It is enough to find the last position in `J` or the first position outside it.
  have pair {x y : WordIndex A N Z B} (hx : x ∈ J) (hy : y ∉ J) (hp : x.part = y.part)
      (hn : y.num = x.num + 1) : (∃ j, IsGreatest J j ∧ (letter j).hasMax = true) ∨
        ∃ j, IsLeast Jᶜ j ∧ (letter j).hasMin = true := by
    refine (consecutive hc hp hn).imp (fun h ↦ ⟨x, ⟨hx, fun z hz ↦ ?_⟩, h⟩)
      fun h ↦ ⟨y, ⟨hy, fun z hz ↦ ?_⟩, h⟩
    · have := lt_iff.1 (lt_of_not_ge fun h ↦ hy (hJ h hz))
      exact le_iff.2 (by omega)
    · have := lt_iff.1 (lt_of_not_ge fun h ↦ hz (hJ h hx))
      exact le_iff.2 (by omega)
  -- A bounded nonempty set of coordinates in one part has a last position.
  have last {x : WordIndex A N Z B} (hx : x ∈ J) (u : ℤ)
      (hu : ∀ z ∈ J, z.part = x.part → z.num ≤ u) :
      ∃ x' ∈ J, x'.part = x.part ∧ ∀ z ∈ J, z.part = x.part → z.num ≤ x'.num := by
    obtain ⟨n, ⟨x', hx', hp, rfl⟩, hmax⟩ := Int.exists_greatest_of_bdd
      (P := fun n ↦ ∃ z ∈ J, z.part = x.part ∧ z.num = n)
      ⟨u, by rintro _ ⟨z, hz, hz', rfl⟩; exact hu z hz hz'⟩ ⟨x.num, x, hx, rfl, rfl⟩
    exact ⟨x', hx', hp, fun z hz hz' ↦ hmax _ ⟨z, hz, hz', rfl⟩⟩
  have atop (h : top ∈ J) : ∃ j, IsGreatest J j ∧ (letter j).hasMax = true :=
    ⟨top, ⟨h, fun z _ ↦ htop z⟩, htop'⟩
  have first {y : WordIndex A N Z B} (hy : y.part = 2) (hy' : y.num = 0) :
      (letter y).hasMin = true := by
    refine hB _ ?_
    cases B with
    | nil => have := y.prop; simp at this; omega
    | cons b B => simp [letter, hy, hy']
  by_cases ht : top ∈ J
  · exact .inl (atop ht)
  have hBne (h : N ≠ [] ∨ Z ≠ []) : 0 < B.length := by
    refine List.length_pos_iff.2 fun hB ↦ ?_
    have := Option.mem_def.1 ‹t ∈ _›
    rw [final, ite_eq_right fun h' ↦ h.elim (· h'.1) (· h'.2.1), hB] at this
    simp at this
  -- The first position of the last word, when it is the first outside `J`.
  have cut (hl : 0 < B.length) (h : ∀ z : WordIndex A N Z B, z.part ≠ 2 → z ∈ J)
      (h' : ∀ z ∈ J, z.part ≠ 2) : ∃ j, IsLeast Jᶜ j ∧ (letter j).hasMin = true := by
    let y : WordIndex A N Z B := mk 2 0 (.inr (.inr ⟨rfl, le_rfl, by exact_mod_cast hl⟩))
    refine ⟨y, ⟨fun hy ↦ h' y hy rfl, fun z hz ↦ ?_⟩, first rfl rfl⟩
    have h₁ : z.part = 2 := by
      by_contra h₁
      exact hz (h z h₁)
    have := z.prop
    refine le_iff.2 (.inr ⟨h₁.symm, ?_⟩)
    simp only [y, num_mk]
    omega
  by_cases h₂ : ∃ x ∈ J, x.part = 2
  · obtain ⟨x, hx, hx₂⟩ := h₂
    obtain ⟨x', hx', hp, hmax⟩ := last hx B.length fun z _ hz ↦ by have := z.prop; omega
    have htx := lt_iff.1 (lt_of_not_ge fun h ↦ ht (hJ h hx'))
    have := top.prop
    have hx'p := x'.prop
    refine pair hx' (y := mk 2 (x'.num + 1) (.inr (.inr ⟨rfl, by omega, by omega⟩)))
      (fun h ↦ ?_) (by simp; omega) rfl
    have := hmax _ h (by simp [hx₂])
    simp at this
  push Not at h₂
  by_cases h₁ : ∃ x ∈ J, x.part = 1
  · obtain ⟨x, hx, hx₁⟩ := h₁
    have hZ' : Z ≠ [] := by
      rcases x.prop with h | h | h
      · omega
      · exact h.2
      · omega
    by_cases hall : ∀ z : WordIndex A N Z B, z.part = 1 → z ∈ J
    · refine .inr (cut (hBne (.inr hZ')) (fun z hz ↦ ?_) h₂)
      by_cases hz₁ : z.part = 1
      · exact hall z hz₁
      · have := z.prop
        exact hJ (le_iff.2 (.inl (by omega))) hx
    · push Not at hall
      obtain ⟨z, hz, hzJ⟩ := hall
      obtain ⟨x', hx', hp, hmax⟩ := last hx z.num fun w hw hw' ↦ by
        by_contra! h
        exact hzJ (hJ (le_iff.2 (.inr ⟨by omega, h.le⟩)) hw)
      refine pair hx' (y := mk 1 (x'.num + 1) (.inr (.inl ⟨rfl, hZ'⟩))) (fun h ↦ ?_)
        (by simp; omega) rfl
      have := hmax _ h (by simp [hx₁])
      simp at this
  push Not at h₁
  obtain ⟨x, hx⟩ := hJne
  have hJ₀ (z) (hz : z ∈ J) : z.part = 0 := by
    have := z.prop
    have := h₁ z hz
    have := h₂ z hz
    omega
  by_cases hall : ∀ z : WordIndex A N Z B, z.part = 0 → z ∈ J
  · by_cases hN : N = []
    · by_cases hZ' : Z = []
      · have := top.prop
        have hB' := hfin hN hZ'
        subst hN
        subst hZ'
        subst hB'
        simp at this
        exact (ht (hall top (by omega))).elim
      · have hA : A ≠ [] := by simpa [hN] using hne
        have hl : 0 < A.length := List.length_pos_iff.2 hA
        let y : WordIndex A N Z B := mk 0 (A.length - 1) (.inl ⟨rfl, by omega, .inl (by omega)⟩)
        refine .inl ⟨y, ⟨hall y rfl, fun z hz ↦ le_iff.2 (.inr ⟨hJ₀ z hz, ?_⟩)⟩, ?_⟩
        · have := z.prop
          have := hJ₀ z hz
          simp only [y, num_mk]
          simp only [hN, ne_eq, not_true_eq_false, or_false] at *
          omega
        · refine (hZ hZ').2 _ ?_
          have e : ((A.length : ℤ) - 1).toNat = A.length - 1 := by omega
          have hl' : A.length - 1 < A.length := by omega
          simp [y, letter, e, hl', List.getLast?_eq_getElem?]
    · have hZ' : Z = [] := by
        by_contra hZ'
        exact hN (hZ hZ').1
      refine .inr (cut (hBne (.inl hN)) (fun z hz ↦ hall z ?_) h₂)
      rcases z.prop with h | h | h
      · exact h.1
      · exact (h.2 hZ').elim
      · exact (hz h.1).elim
  · push Not at hall
    obtain ⟨z, hz, hzJ⟩ := hall
    obtain ⟨x', hx', hp, hmax⟩ := last hx z.num fun w hw hw' ↦ by
      by_contra! h
      have := hJ₀ x hx
      exact hzJ (hJ (le_iff.2 (.inr ⟨by omega, h.le⟩)) hw)
    have hx₀ := hJ₀ x hx
    have hlt := lt_iff.1 (lt_of_not_ge fun h ↦ hzJ (hJ h hx'))
    have hx'p := x'.prop
    refine pair hx' (y := mk 0 (x'.num + 1) (.inl ⟨rfl, by omega, ?_⟩)) (fun h ↦ ?_)
      (by simp; omega) rfl
    · rcases z.prop with h | h | h
      · exact h.2.2.imp (by omega) id
      · omega
      · omega
    · have := hmax _ h (by simp [hx₀])
      simp at this

/-! ### The homeomorphism group -/

/-- Every homeomorphism fixes each block outside the middle part, translates the blocks of the
middle part, preserves the kinds of blocks, and acts on each copy of the integers by a translation
and on every other block by the unique isomorphism. -/
theorem homeomorphism_form (hr : Reduced A N Z B) (h : WordSum A N Z B ≃ₜ WordSum A N Z B) :
    ∃ (k : ℤ) (s : WordIndex A N Z B → ℤ), (∀ i, letter i ≠ .int → s i = 0) ∧ ∀ x,
      (h x).idx.part = x.idx.part ∧
      (h x).idx.num = x.idx.num + (if x.idx.part = 1 then k else 0) ∧
      letter (h x).idx = letter x.idx ∧ (h x).pos = x.pos + s x.idx := by
  obtain ⟨φ, s, hφ, hs, hh⟩ := BlockSum.exists_form (separated hr) h
  obtain ⟨k, hk⟩ := exists_translation φ
  refine ⟨k, s, hs, fun x ↦ ⟨?_, ?_, ?_, (hh x).2⟩⟩
  · rw [(hh x).1, part_apply]
  · rw [(hh x).1]
    by_cases hx : x.idx.part = 1
    · rw [ite_eq_left hx, hk _ hx]
    · rw [ite_eq_right hx, apply_eq_of_part_ne_one hx, add_zero]
  · rw [(hh x).1, hφ]

/-- Translating the middle part by whole copies of its word, and each copy of the integers by any
amount, gives a homeomorphism. -/
theorem exists_homeomorphism (t : ℤ) (s : WordIndex A N Z B → ℤ)
    (hs : ∀ i, letter i ≠ .int → s i = 0) :
    ∃ h : WordSum A N Z B ≃ₜ WordSum A N Z B, ∀ x, (h x).idx.part = x.idx.part ∧
      (h x).idx.num = x.idx.num + (if x.idx.part = 1 then Z.length * t else 0) ∧
      (h x).pos = x.pos + s x.idx := by
  obtain ⟨h, hh⟩ := BlockSum.exists_homeo (preserves_shift t) s hs
  refine ⟨h, fun x ↦ ⟨by rw [(hh x).1, part_shift], ?_, (hh x).2⟩⟩
  rw [(hh x).1, num_shift]
  split_ifs <;> simp

private theorem exists_moved (hZ : Z ≠ []) {x : WordIndex A N Z B} (hx : x.part = 1) :
    ∃ φ : WordIndex A N Z B ≃o WordIndex A N Z B,
      BlockSum.Preserves (letter (A := A) (N := N) (Z := Z) (B := B)) φ ∧ φ x ≠ x ∧
      ∀ y, y.part ≠ 1 → φ y = y := by
  refine ⟨shift (Z.length * 1), preserves_shift 1, fun h ↦ ?_, fun y hy ↦
    apply_eq_of_part_ne_one hy _⟩
  have := congrArg num h
  rw [num_shift, ite_eq_left hx] at this
  have := List.length_pos_iff.2 hZ
  omega

theorem rigidSpace (hr : Reduced A N Z B) (h : Z = [] ∧ .int ∉ A ++ N ++ B) :
    RigidSpace (WordSum A N Z B) := by
  refine BlockSum.rigidSpace (separated hr) (fun φ _ x ↦ apply_eq h.1 φ x) fun x hx ↦ h.2 ?_
  have := letter_mem x
  rwa [hx, h.1, List.append_nil] at this

theorem not_rigidSpace (h : Z ≠ [] ∨ .int ∈ A ++ N ++ Z ++ B) :
    ¬RigidSpace (WordSum A N Z B) := by
  rcases h with h | h
  · obtain ⟨φ, hφ, hx, -⟩ := exists_moved (A := A) (N := N) (B := B) h
      (x := mk 1 0 (.inr (.inl ⟨rfl, h⟩))) rfl
    exact BlockSum.not_rigidSpace_of_moves hφ hx
  · obtain ⟨x, hx⟩ := exists_of_mem h
    exact BlockSum.not_rigidSpace_of_int hx

theorem abelianHomeomorphismGroup (hr : Reduced A N Z B) (h : .int ∉ Z) :
    AbelianHomeomorphismGroup (WordSum A N Z B) :=
  BlockSum.abelianHomeomorphismGroup (separated hr) (fun φ ψ _ _ ↦ apply_comm φ ψ)
    fun φ _ _ hx ↦ apply_eq_of_part_ne_one (fun hp ↦ h (hx ▸ letter_one hp)) φ

theorem not_abelianHomeomorphismGroup (h : .int ∈ Z) :
    ¬AbelianHomeomorphismGroup (WordSum A N Z B) := by
  obtain ⟨x, hx, hx'⟩ := exists_of_mem_Z (A := A) (N := N) (B := B) h
  obtain ⟨φ, hφ, hne, -⟩ := exists_moved (List.ne_nil_of_mem h) hx
  exact BlockSum.not_abelianHomeomorphismGroup hφ hx' hne

private theorem finite_int (h : .int ∉ N ++ Z) :
    {x : WordIndex A N Z B | letter x = .int}.Finite := by
  simp only [List.mem_append, not_or] at h
  refine finite_bounded.subset fun x hx ↦ ⟨fun h₀ ↦ ?_, fun h₁ ↦ ?_⟩
  · by_contra h'
    exact h.1 ((show letter x = .int from hx) ▸ letter_zero_ge h₀ h')
  · exact (h.2 ((show letter x = .int from hx) ▸ letter_one h₁)).elim

theorem countableHomeomorphismGroup (hr : Reduced A N Z B) (h : .int ∉ N ++ Z) :
    CountableHomeomorphismGroup (WordSum A N Z B) :=
  BlockSum.countableHomeomorphismGroup (separated hr) (finite_int h)

theorem not_countableHomeomorphismGroup (h : .int ∈ N ++ Z) :
    ¬CountableHomeomorphismGroup (WordSum A N Z B) := by
  refine BlockSum.not_countableHomeomorphismGroup ?_
  rcases List.mem_append.1 h with h | h <;> obtain ⟨i, hi, hi'⟩ := List.getElem_of_mem h
  · choose x hx hx' hx'' using exists_letter_N (A := A) (Z := Z) (B := B) hi
    refine infinite_of_injective_forall_mem (f := x) (fun m n hmn ↦ ?_) fun n ↦ (hx'' n).trans hi'
    have := (hx' m).symm.trans ((congrArg num hmn).trans (hx' n))
    have hl : (N.length : ℤ) ≠ 0 := by omega
    exact_mod_cast mul_left_cancel₀ hl (add_left_cancel this)
  · choose x hx hx' hx'' using exists_letter_Z (A := A) (N := N) (B := B) hi
    refine infinite_of_injective_forall_mem (f := x) (fun m n hmn ↦ ?_) fun n ↦ (hx'' n).trans hi'
    have := (hx' m).symm.trans ((congrArg num hmn).trans (hx' n))
    have hl : (Z.length : ℤ) ≠ 0 := by omega
    exact mul_left_cancel₀ hl (add_left_cancel this)

theorem exists_trivial_stabiliser (hr : Reduced A N Z B) (h : .int ∉ N ++ Z ∧
    (A ++ B).count .int + (if Z = [] then 0 else 1) = 1) :
    ¬∀ x : WordSum A N Z B, ∃ e : WordSum A N Z B ≃ₜ WordSum A N Z B,
      e x = x ∧ e ≠ Homeomorph.refl _ := by
  obtain ⟨h, hc⟩ := h
  simp only [List.mem_append, not_or] at h
  have outer (x : WordIndex A N Z B) (hx : letter x = .int) :
      x.part ≠ 1 ∧ (x.part = 0 → x.num < A.length) := by
    refine ⟨fun h₁ ↦ h.2 (hx ▸ letter_one h₁), fun h₀ ↦ ?_⟩
    by_contra h'
    exact h.1 (hx ▸ letter_zero_ge h₀ h')
  by_cases hZ : Z = []
  · rw [ite_eq_left hZ] at hc
    have hmem : OrderBlock.int ∈ A ++ N ++ B := by
      have : OrderBlock.int ∈ A ++ B := List.count_pos_iff.1 (by omega)
      simp only [List.mem_append] at this ⊢
      tauto
    obtain ⟨x, hx, hx'⟩ := exists_of_mem_ends (Z := Z) hmem
    refine BlockSum.exists_trivial_stabiliser (separated hr) x (fun φ _ _ y ↦ apply_eq hZ φ y)
      fun y hy ↦ ?_
    exact eq_of_count_le_one (b := .int) (by omega) (outer y hy).1 (outer y hy).2 hy hx
      (outer x hx').2 hx'
  · rw [ite_eq_right hZ] at hc
    have h₀ : OrderBlock.int ∉ A ++ B := List.count_eq_zero.1 (by omega)
    refine BlockSum.exists_trivial_stabiliser (separated hr) (mk 1 0 (.inr (.inl ⟨rfl, hZ⟩)))
      (fun φ _ hφ y ↦ ?_) fun y hy ↦ ?_
    · by_cases hy : y.part = 1
      · obtain ⟨k, hk⟩ := exists_translation φ
        have h₁ := hk _ (part_mk 1 0 (.inr (.inl ⟨rfl, hZ⟩)))
        rw [hφ] at h₁
        have h₂ := hk y hy
        simp only [num_mk] at h₁
        exact ext (part_apply φ y) (by omega)
      · exact apply_eq_of_part_ne_one hy φ
    · have := letter_mem y
      rw [hy] at this
      simp only [List.mem_append] at this h₀
      tauto

theorem nontrivial_stabilisers (h : 2 ≤ (A ++ B).count .int + if Z = [] then 0 else 1)
    (x : WordSum A N Z B) :
    ∃ e : WordSum A N Z B ≃ₜ WordSum A N Z B, e x = x ∧ e ≠ Homeomorph.refl _ := by
  refine BlockSum.nontrivial_stabilisers (fun i ↦ ?_) x
  by_cases hZ : Z = []
  · rw [ite_eq_left hZ] at h
    obtain ⟨y, z, hyz, hy, hz⟩ := exists_ne_of_two_le_count (N := N) (Z := Z) h
    by_cases hi : y = i
    · exact .inl ⟨z, hi ▸ hyz.symm, hz⟩
    · exact .inl ⟨y, hi, hy⟩
  · rw [ite_eq_right hZ] at h
    have hmem : OrderBlock.int ∈ A ++ N ++ B := by
      have : OrderBlock.int ∈ A ++ B := List.count_pos_iff.1 (by omega)
      simp only [List.mem_append] at this ⊢
      tauto
    obtain ⟨y, hy, hy'⟩ := exists_of_mem_ends (Z := Z) hmem
    by_cases hi : y = i
    · obtain ⟨φ, hφ, hne, hfix⟩ := exists_moved (A := A) (N := N) (B := B) hZ
        (x := mk 1 0 (.inr (.inl ⟨rfl, hZ⟩))) rfl
      exact .inr ⟨φ, hφ, hfix i (hi ▸ hy), _, hne⟩
    · exact .inl ⟨y, hi, hy'⟩

theorem finitelyManyOrbitsSpace (h : N = [] ∧ ∀ b ∈ A ++ Z ++ B, b = .int ∨ b = .point) :
    FinitelyManyOrbitsSpace (WordSum A N Z B) := by
  obtain ⟨rfl, h⟩ := h
  refine BlockSum.finitelyManyOrbitsSpace finite_bounded (fun x ↦ ?_) fun x ↦
    h _ (by simpa using letter_mem x)
  by_cases hx : x.part = 1
  · have hZ : Z ≠ [] := by
      rcases x.prop with h | h | h
      · omega
      · exact h.2
      · omega
    have hl : (0 : ℤ) < Z.length := by exact_mod_cast List.length_pos_iff.2 hZ
    refine ⟨mk 1 (x.num % Z.length) (.inr (.inl ⟨rfl, hZ⟩)), ⟨by simp, fun _ ↦
      ⟨Int.emod_nonneg _ hl.ne', Int.emod_lt_of_pos _ hl⟩⟩,
      shift (Z.length * (x.num / Z.length)), preserves_shift _, ext hx.symm ?_⟩
    rw [num_shift, ite_eq_left (part_mk _ _ _), num_mk]
    exact Int.emod_add_mul_ediv _ _
  · refine ⟨x, ⟨fun h₀ ↦ ?_, fun h₁ ↦ (hx h₁).elim⟩, OrderIso.refl _,
      BlockSum.preserves_refl, rfl⟩
    have := x.prop
    simp only [ne_eq, not_true_eq_false, or_false] at this
    omega

theorem not_finitelyManyOrbitsSpace (hr : Reduced A N Z B)
    (h : ∃ b ∈ A ++ N ++ Z ++ B, b = .up ∨ b = .down) :
    ¬FinitelyManyOrbitsSpace (WordSum A N Z B) := by
  obtain ⟨b, hb, hb'⟩ := h
  obtain ⟨x, rfl⟩ := exists_of_mem hb
  exact BlockSum.not_finitelyManyOrbitsSpace (separated hr) hb'

theorem homeomorphismFixedPointProperty (hr : Reduced A N Z B)
    (h : ∃ b ∈ A ++ N ++ B, b ≠ .int) : HomeomorphismFixedPointProperty (WordSum A N Z B) := by
  obtain ⟨b, hb, hb'⟩ := h
  obtain ⟨x, hx, rfl⟩ := exists_of_mem_ends (Z := Z) hb
  exact BlockSum.homeomorphismFixedPointProperty (separated hr) hb' fun φ _ ↦
    apply_eq_of_part_ne_one hx φ

theorem not_homeomorphismFixedPointProperty (h : ∀ b ∈ A ++ N ++ B, b = .int) :
    ¬HomeomorphismFixedPointProperty (WordSum A N Z B) := by
  refine BlockSum.not_homeomorphismFixedPointProperty (preserves_shift 1) fun x ↦ ?_
  by_cases hx : letter x = .int
  · exact .inr hx
  · have h₁ := part_eq_one_of_ne (x := x) fun h' ↦ hx (h _ h')
    refine .inl fun h₂ ↦ ?_
    have := congrArg num h₂
    rw [num_shift, ite_eq_left h₁] at this
    have := List.length_pos_iff.2 (List.ne_nil_of_mem (letter_one h₁))
    omega

theorem homogeneousSpace (h : A ++ N ++ B = [] ∧ ∀ b ∈ Z, b = .int) :
    HomogeneousSpace (WordSum A N Z B) := by
  have h₁ (x : WordIndex A N Z B) : x.part = 1 := part_eq_one_of_ne (by simp [h.1])
  have h₂ (x : WordIndex A N Z B) : letter x = .int := h.2 _ (letter_one (h₁ x))
  refine BlockSum.homogeneousSpace (fun x y ↦ ⟨shift (y.num - x.num), fun z ↦ ?_, ?_⟩) h₂
  · rw [h₂, h₂]
  · refine ext ((h₁ x).trans (h₁ y).symm) ?_
    rw [num_shift, ite_eq_left (h₁ x)]
    ring

theorem not_homogeneousSpace (hr : Reduced A N Z B) (h : Z ≠ [] ∧ (A ++ N ++ B ≠ [] ∨
    .int ∈ Z ∧ ∃ b ∈ Z, b ≠ .int)) : ¬HomogeneousSpace (WordSum A N Z B) := by
  obtain ⟨hZ, h | ⟨h, b, hb, hb'⟩⟩ := h
  · obtain ⟨b, hb⟩ := List.exists_mem_of_ne_nil _ h
    obtain ⟨x, hx, -⟩ := exists_of_mem_ends (Z := Z) hb
    refine BlockSum.not_homogeneousSpace (separated hr) (i := x)
      (j := mk 1 0 (.inr (.inl ⟨rfl, hZ⟩))) fun φ _ hφ ↦ hx ?_
    rw [← part_apply φ, hφ, part_mk]
  · obtain ⟨x, -, hx⟩ := exists_of_mem_Z (A := A) (N := N) (B := B) h
    obtain ⟨y, -, rfl⟩ := exists_of_mem_Z (A := A) (N := N) (B := B) hb
    refine BlockSum.not_homogeneousSpace (separated hr) (i := x) (j := y) fun φ hφ hxy ↦ hb' ?_
    rw [← hx, ← hφ x, hxy]

end WordSum

end TopologyByExample
