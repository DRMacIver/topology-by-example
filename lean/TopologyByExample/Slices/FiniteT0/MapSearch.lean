/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Basic
public import Mathlib.Data.Nat.Bitwise

/-!
# Search-tree certificates for self-maps of finite posets

A finite poset on the points `0, …, n - 1` is encoded by a natural number `downs` made of `n`
blocks of `n` bits: bit `i` of block `j` is set exactly when `i ≤ j`. A second number `ups` holds
the transposed blocks (the points above each point); the checker verifies the transposition.

A *state* is a natural number of `n` blocks of `n` bits, the *domain* of each point; a map `f`
lies in a state when bit `f i` of block `i` is set for every point `i` (`Sat`). Reading and
writing a block costs a bounded number of operations on numerals, which the kernel evaluates
with GMP, so the checker runs under `decide +kernel` without lists of masks.

Propagation narrows a state without losing any order-preserving map in it. For a pair `x ≤ y`,
the image of `y` lies above some point of the domain of `x`, and the image of `x` lies below
some point of the domain of `y`. In strict mode, for injective maps that also reflect the order,
a point `x` whose domain is a single point `v` removes `v` from the domain of every other point,
and the points comparable with `v` from the domain of every point incomparable with `x`. A state
is a square matrix of bits, and each of these steps narrows all the domains at once using a few
products of block matrices (`matMul`), each costing `O(n)` operations on numerals; a sweep
uses all the comparable pairs, not only the covering ones.

A certificate is a list of tokens, read in preorder as a search tree:

* `0`: propagation has emptied some domain;
* `1 j`: propagation has reached the single map number `j` of the list `accepted`, given by its
  list of images;
* `2 x v`: split into the states with the domain of `x` cut down to `v`, and with `v` removed.

Propagation runs until nothing changes, at most `fuel` sweeps, and at a leaf stops as soon as
the leaf's condition holds.

`Problem.run_sound` proves once that a checked certificate covers every admissible map in the
starting state: it is one of the accepted maps. The certificates themselves are produced by
`tools/finite_t0_certificates.py`, which runs the same propagation.

## Main definitions and results

* `TopologyByExample.FinitePoset.MapSearch.Problem.run`: the checker.
* `TopologyByExample.FinitePoset.MapSearch.Problem.run_sound`: its soundness.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

/-! ### Bits and blocks

The definitions use the primitive operations on natural numbers (`Nat.land` rather than `&&&`
and so on): the kernel evaluates them directly, without unfolding instances. -/

/-- Bit `i` of `m`. -/
def bit (m i : ℕ) : Bool := Nat.beq (Nat.mod (Nat.shiftRight m i) 2) 1

theorem bit_eq (m i : ℕ) : bit m i = m.testBit i := by
  rw [Nat.testBit_eq_decide_div_mod_eq, ← Nat.shiftRight_eq_div_pow]
  unfold bit
  by_cases h : m >>> i % 2 = 1
  · rw [decide_eq_true h]
    exact Nat.beq_eq_true_eq _ _ ▸ h
  · rw [decide_eq_false h]
    exact Bool.eq_false_iff.mpr fun h' ↦ h (Nat.eq_of_beq_eq_true h')

/-- The bits of `a` that are not bits of `b`. -/
def diff (a b : ℕ) : ℕ := Nat.xor a (Nat.land a b)

theorem testBit_diff (a b i : ℕ) : (diff a b).testBit i = (a.testBit i && !b.testBit i) := by
  change (a ^^^ (a &&& b)).testBit i = _
  rw [Nat.testBit_xor, Nat.testBit_and]
  cases a.testBit i <;> cases b.testBit i <;> rfl

/-- The mask of the `n` lowest bits. -/
def full (n : ℕ) : ℕ := Nat.sub (Nat.pow 2 n) 1

theorem testBit_full (n i : ℕ) : (full n).testBit i = decide (i < n) :=
  Nat.testBit_two_pow_sub_one n i

/-- Block `x` of width `n` of `S`. -/
def blk (n S x : ℕ) : ℕ := Nat.land (Nat.shiftRight S (Nat.mul x n)) (full n)

theorem testBit_blk (n S x i : ℕ) :
    (blk n S x).testBit i = (decide (i < n) && S.testBit (x * n + i)) := by
  change ((S >>> (x * n)) &&& full n).testBit i = _
  rw [Nat.testBit_and, Nat.testBit_shiftRight, testBit_full, Bool.and_comm]

theorem lt_of_testBit_blk {n S x i : ℕ} (h : (blk n S x).testBit i = true) : i < n := by
  rw [testBit_blk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

theorem blk_lt (n S x : ℕ) : blk n S x < 2 ^ n :=
  Nat.lt_pow_two_of_testBit _ fun _ hi ↦ by
    rw [testBit_blk, decide_eq_false (by omega), Bool.false_and]

/-- Bits of a block shifted into place `x` sit in block `x` only. -/
theorem testBit_shiftLeft_block {n t x y i : ℕ} (ht : t < 2 ^ n) (hi : i < n) :
    (t <<< (x * n)).testBit (y * n + i) = (decide (y = x) && t.testBit i) := by
  rw [Nat.testBit_shiftLeft]
  rcases lt_trichotomy y x with h | rfl | h
  · have : (y + 1) * n ≤ x * n := Nat.mul_le_mul_right n h
    rw [Nat.succ_mul] at this
    rw [decide_eq_false (by omega), decide_eq_false h.ne, Bool.false_and, Bool.false_and]
  · rw [decide_eq_true (by omega), decide_eq_true rfl, Nat.add_sub_cancel_left]
  · have : (x + 1) * n ≤ y * n := Nat.mul_le_mul_right n h
    rw [Nat.succ_mul] at this
    rw [decide_eq_false h.ne', Bool.false_and,
      Nat.testBit_lt_two_pow (ht.trans_le (Nat.pow_le_pow_right Nat.zero_lt_two (by omega))),
      Bool.and_false]

/-- Replace block `x` of `S` by `m`, for `m < 2 ^ n`. -/
def setBlk (n S x m : ℕ) : ℕ := Nat.xor S (Nat.shiftLeft (Nat.xor (blk n S x) m) (Nat.mul x n))

theorem blk_setBlk {n S x m : ℕ} (hm : m < 2 ^ n) (y : ℕ) :
    blk n (setBlk n S x m) y = if y = x then m else blk n S y := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [testBit_blk]
  by_cases hi : i < n
  · change (decide (i < n) && (S ^^^ ((blk n S x ^^^ m) <<< (x * n))).testBit (y * n + i)) = _
    rw [decide_eq_true hi, Bool.true_and, Nat.testBit_xor,
      testBit_shiftLeft_block (Nat.xor_lt_two_pow (blk_lt n S x) hm) hi]
    split_ifs with hy
    · subst hy
      rw [decide_eq_true rfl, Bool.true_and, Nat.testBit_xor, testBit_blk, decide_eq_true hi,
        Bool.true_and, ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]
    · rw [decide_eq_false hy, Bool.false_and, Bool.xor_false, testBit_blk, decide_eq_true hi,
        Bool.true_and]
  · rw [decide_eq_false hi, Bool.false_and]
    split_ifs
    · exact (Nat.testBit_lt_two_pow
        (hm.trans_le (Nat.pow_le_pow_right Nat.zero_lt_two (by omega)))).symm
    · rw [testBit_blk, decide_eq_false hi, Bool.false_and]

/-- The map `f` lies in the state `S`: bit `f i` of block `i` is set for each point `i`. -/
def Sat (n S : ℕ) (f : ℕ → ℕ) : Prop := ∀ i < n, (blk n S i).testBit (f i) = true

theorem sat_setBlk {n S x m : ℕ} {f : ℕ → ℕ} (hS : Sat n S f) (hm : m < 2 ^ n)
    (hx : x < n → m.testBit (f x) = true) : Sat n (setBlk n S x m) f := by
  intro i hi
  rw [blk_setBlk hm]
  split_ifs with h
  · subst h
    exact hx hi
  · exact hS i hi

/-- `S` with block `x` intersected with `m`. -/
def andBlk (n S x m : ℕ) : ℕ := setBlk n S x (Nat.land (blk n S x) m)

theorem sat_andBlk {n S x m : ℕ} {f : ℕ → ℕ} (hS : Sat n S f)
    (hx : x < n → m.testBit (f x) = true) : Sat n (andBlk n S x m) f :=
  sat_setBlk hS (Nat.lt_of_le_of_lt Nat.and_le_left (blk_lt n S x)) fun h ↦ by
    change ((blk n S x) &&& m).testBit (f x) = true
    rw [Nat.testBit_and, hS x h, hx h, Bool.true_and]

/-- `S` with the bits of `m` removed from block `x`. -/
def diffBlk (n S x m : ℕ) : ℕ := setBlk n S x (diff (blk n S x) m)

theorem sat_diffBlk {n S x m : ℕ} {f : ℕ → ℕ} (hS : Sat n S f)
    (hx : x < n → m.testBit (f x) = false) : Sat n (diffBlk n S x m) f :=
  sat_setBlk hS (Nat.lt_pow_two_of_testBit _ fun i hi ↦ by
      rw [testBit_diff, Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (blk_lt n S x)
        (Nat.pow_le_pow_right Nat.zero_lt_two hi)), Bool.false_and]) fun h ↦ by
    rw [testBit_diff, hS x h, hx h]
    rfl

theorem full_lt (n : ℕ) : full n < 2 ^ n :=
  Nat.lt_pow_two_of_testBit _ fun i hi ↦ by rw [testBit_full, decide_eq_false (by omega)]

/-- The state whose block `x < k` is `F x`, cut down to `n` bits. -/
def buildState (n : ℕ) (F : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | x + 1 => Nat.lor (buildState n F x) (Nat.shiftLeft (Nat.land (F x) (full n)) (Nat.mul x n))

theorem testBit_buildState_block {n : ℕ} (F : ℕ → ℕ) {x i : ℕ} (hi : i < n) :
    ∀ k, (buildState n F k).testBit (x * n + i) = (decide (x < k) && (F x).testBit i)
  | 0 => by rw [buildState, Nat.zero_testBit, decide_eq_false (Nat.not_lt_zero x),
      Bool.false_and]
  | k + 1 => by
    change (buildState n F k ||| ((F k &&& full n) <<< (k * n))).testBit (x * n + i) = _
    rw [Nat.testBit_or, testBit_buildState_block F hi k,
      testBit_shiftLeft_block (Nat.and_lt_two_pow _ (full_lt n)) hi, Nat.testBit_and,
      testBit_full, decide_eq_true hi, Bool.and_true]
    by_cases h : x = k
    · subst h
      simp
    · by_cases h' : x < k
      · simp [h, h', Nat.lt_succ_of_lt h']
      · simp [h, h', show ¬x < k + 1 by omega]

theorem testBit_blk_buildState (n : ℕ) (F : ℕ → ℕ) (k x b : ℕ) :
    (blk n (buildState n F k) x).testBit b =
      (decide (b < n) && decide (x < k) && (F x).testBit b) := by
  rw [testBit_blk]
  by_cases hb : b < n
  · rw [testBit_buildState_block F hb, decide_eq_true hb, Bool.true_and, Bool.true_and]
  · rw [decide_eq_false hb, Bool.false_and, Bool.false_and, Bool.false_and]

/-! ### Products of block matrices

A number of `n` blocks of `n` bits is a square matrix of bits, block `y` being row `y`. The
product `matMul n A B` has as block `y` the union of the blocks `v` of `B` over the bits `v` of
block `y` of `A`. It is computed one column `v` at a time: the bits `v` of all the blocks of
`A`, brought down to the lowest bit of each block by a shift and the mask `ones n`, are
multiplied by block `v` of `B`, which copies that block into every selected place without
carries. A product costs `O(n)` operations on numerals of `n ^ 2` bits; the loop handles four
columns at a time. -/

/-- The number whose `n` blocks of width `n` are all `1`. -/
def ones (n : ℕ) : ℕ := buildState n (fun _ ↦ 1) n

theorem eq_zero_of_testBit_one {j : ℕ} (h : (1 : ℕ).testBit j = true) : j = 0 := by
  rw [show (1 : ℕ) = 2 ^ 0 from rfl, Nat.testBit_two_pow, decide_eq_true_eq] at h
  exact h.symm

theorem mod_eq_zero_of_testBit_ones {n p : ℕ} (h : (ones n).testBit p = true) : p % n = 0 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [ones, buildState] at h
  · have hb := testBit_buildState_block (n := n) (fun _ ↦ 1) (x := p / n) (Nat.mod_lt p hn) n
    rw [Nat.div_add_mod'] at hb
    unfold ones at h
    rw [hb, Bool.and_eq_true] at h
    exact eq_zero_of_testBit_one h.2

theorem testBit_ones_mul {n y : ℕ} (hy : y < n) : (ones n).testBit (y * n) = true := by
  have hb := testBit_buildState_block (n := n) (fun _ ↦ 1) (x := y) (i := 0) (by omega) n
  rw [Nat.add_zero] at hb
  unfold ones
  rw [hb, decide_eq_true hy]
  rfl

/-- A number whose bits are at multiples of `n` splits as its lowest bit and the rest. -/
theorem mul_split {n m c : ℕ} (hm : m < 2 ^ n) (hc : ∀ p, c.testBit p = true → p % n = 0) :
    c * m = 2 ^ n * (c / 2 ^ n * m) + c % 2 ^ n * m ∧ c % 2 ^ n * m < 2 ^ n ∧
      (c % 2 ^ n = 0 ∨ c % 2 ^ n = 1) := by
  have hlow : c % 2 ^ n < 2 ^ 1 := Nat.lt_pow_two_of_testBit _ fun j hj ↦ by
    rw [Nat.testBit_mod_two_pow]
    cases hcj : c.testBit j
    · rw [Bool.and_false]
    · have h0 := hc j hcj
      have : ¬j < n := fun h ↦ by rw [Nat.mod_eq_of_lt h] at h0; omega
      rw [decide_eq_false this, Bool.false_and]
  have h01 : c % 2 ^ n = 0 ∨ c % 2 ^ n = 1 := by
    rw [pow_one] at hlow
    omega
  refine ⟨?_, ?_, h01⟩
  · conv_lhs => rw [← Nat.div_add_mod c (2 ^ n)]
    rw [Nat.add_mul, Nat.mul_assoc]
  · rcases h01 with h | h <;> rw [h]
    · simpa using Nat.two_pow_pos n
    · simpa using hm

/-- Multiplying a number whose bits are at multiples of `n` by `m < 2 ^ n` puts a copy of `m`
in each block whose lowest bit is set. -/
theorem testBit_mul_block {n m i : ℕ} (hm : m < 2 ^ n) (hi : i < n) :
    ∀ (y c : ℕ), (∀ p, c.testBit p = true → p % n = 0) →
      (c * m).testBit (y * n + i) = (c.testBit (y * n) && m.testBit i) := by
  intro y
  induction y with
  | zero =>
    intro c hc
    obtain ⟨hdec, hb, h01⟩ := mul_split hm hc
    rw [hdec, Nat.testBit_two_pow_mul_add _ hb, Nat.zero_mul, Nat.zero_add]
    simp only [hi, ↓reduceIte]
    have h0 : c.testBit 0 = (c % 2 ^ n).testBit 0 := by
      rw [Nat.testBit_mod_two_pow, decide_eq_true (by omega : 0 < n), Bool.true_and]
    rw [h0]
    rcases h01 with h | h <;> rw [h] <;> simp
  | succ y ih =>
    intro c hc
    obtain ⟨hdec, hb, -⟩ := mul_split hm hc
    have hlt : ¬(y + 1) * n + i < n := by rw [Nat.succ_mul]; omega
    rw [hdec, Nat.testBit_two_pow_mul_add _ hb]
    simp only [hlt, ↓reduceIte]
    rw [show (y + 1) * n + i - n = y * n + i by rw [Nat.succ_mul]; omega,
      ih _ fun p hp ↦ ?_, Nat.testBit_div_two_pow, Nat.succ_mul]
    rw [Nat.testBit_div_two_pow] at hp
    have := hc _ hp
    rwa [Nat.add_mod_right] at this

/-- `acc` with block `b` (of width `n`) copied into each block `y` such that bit `y * n` of
`A` is set, where `R` is `ones n`. -/
def colOr (n R A b acc : ℕ) : ℕ := Nat.lor acc (Nat.mul (Nat.land A R) (Nat.land b (full n)))

theorem testBit_colOr {n A b acc y i : ℕ} (hy : y < n) (hi : i < n) :
    (colOr n (ones n) A b acc).testBit (y * n + i) =
      (acc.testBit (y * n + i) || (A.testBit (y * n) && b.testBit i)) := by
  change (acc ||| (A &&& ones n) * (b &&& full n)).testBit _ = _
  rw [Nat.testBit_or, testBit_mul_block (Nat.and_lt_two_pow _ (full_lt n)) hi y _ fun p hp ↦ ?_,
    Nat.testBit_and, Nat.testBit_and, testBit_ones_mul hy, testBit_full, decide_eq_true hi,
    Bool.and_true, Bool.and_true]
  rw [Nat.testBit_and, Bool.and_eq_true] at hp
  exact mod_eq_zero_of_testBit_ones hp.2

/-- Four columns of a product: `colOr` for the columns `0, 1, 2, 3` of `A` and the blocks
`0, 1, 2, 3` of `b`. -/
def colOr4 (n R A b acc : ℕ) : ℕ :=
  colOr n R (Nat.shiftRight A 3) (Nat.shiftRight b (Nat.mul 3 n))
    (colOr n R (Nat.shiftRight A 2) (Nat.shiftRight b (Nat.mul 2 n))
      (colOr n R (Nat.shiftRight A 1) (Nat.shiftRight b n) (colOr n R A b acc)))

theorem testBit_colOr4 {n A b acc y i : ℕ} (hy : y < n) (hi : i < n) :
    (colOr4 n (ones n) A b acc).testBit (y * n + i) = true ↔
      acc.testBit (y * n + i) = true ∨
        ∃ v < 4, A.testBit (y * n + v) = true ∧ b.testBit (v * n + i) = true := by
  change (colOr n (ones n) (A >>> 3) (b >>> (3 * n)) (colOr n (ones n) (A >>> 2) (b >>> (2 * n))
    (colOr n (ones n) (A >>> 1) (b >>> n) (colOr n (ones n) A b acc)))).testBit _ = true ↔ _
  simp only [testBit_colOr hy hi, Nat.testBit_shiftRight, Bool.or_eq_true, Bool.and_eq_true]
  constructor
  · rintro ((((h | h) | h) | h) | h)
    · exact Or.inl h
    · exact Or.inr ⟨0, by omega, by simpa using h⟩
    · exact Or.inr ⟨1, by omega,
        by rw [show y * n + 1 = 1 + y * n by omega, show 1 * n + i = n + i by omega]; exact h⟩
    · exact Or.inr ⟨2, by omega, by rw [show y * n + 2 = 2 + y * n by omega]; exact h⟩
    · exact Or.inr ⟨3, by omega, by rw [show y * n + 3 = 3 + y * n by omega]; exact h⟩
  · rintro (h | ⟨v, hv, h⟩)
    · exact Or.inl (Or.inl (Or.inl (Or.inl h)))
    · rcases (by omega : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3) with rfl | rfl | rfl | rfl
      · exact Or.inl (Or.inl (Or.inl (Or.inr (by simpa using h))))
      · exact Or.inl (Or.inl (Or.inr
          (by rw [show 1 + y * n = y * n + 1 by omega, show n + i = 1 * n + i by omega]; exact h)))
      · exact Or.inl (Or.inr (by rw [show 2 + y * n = y * n + 2 by omega]; exact h))
      · exact Or.inr (by rw [show 3 + y * n = y * n + 3 by omega]; exact h)

/-- `acc` with, in each block `y`, the union of the blocks `v < 4 k` of `B` over the bits `v`
of block `y` of `A`, where `R` is `ones n`. -/
def mulOr (n R : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, acc => acc
  | k + 1, A, B, acc => mulOr n R k (Nat.shiftRight A 4) (Nat.shiftRight B (Nat.mul 4 n))
      (colOr4 n R A (Nat.land B (full (Nat.mul 4 n))) acc)

theorem testBit_mulOr {n y i : ℕ} (hy : y < n) (hi : i < n) :
    ∀ (k A B acc : ℕ), (mulOr n (ones n) k A B acc).testBit (y * n + i) = true ↔
      acc.testBit (y * n + i) = true ∨
        ∃ v < 4 * k, A.testBit (y * n + v) = true ∧ B.testBit (v * n + i) = true
  | 0, A, B, acc => by simp [mulOr]
  | k + 1, A, B, acc => by
    change (mulOr n (ones n) k (A >>> 4) (B >>> (4 * n))
      (colOr4 n (ones n) A (B &&& full (4 * n)) acc)).testBit (y * n + i) = true ↔ _
    rw [testBit_mulOr hy hi k, testBit_colOr4 hy hi]
    simp only [Nat.testBit_shiftRight, Nat.testBit_and, testBit_full, Bool.and_eq_true,
      decide_eq_true_eq]
    constructor
    · rintro ((h | ⟨v, hv, h₁, h₂, -⟩) | ⟨v, hv, h₁, h₂⟩)
      · exact Or.inl h
      · exact Or.inr ⟨v, by omega, h₁, h₂⟩
      · refine Or.inr ⟨v + 4, by omega, ?_, ?_⟩
        · rwa [show y * n + (v + 4) = 4 + (y * n + v) by omega]
        · rwa [show (v + 4) * n + i = 4 * n + (v * n + i) by rw [Nat.add_mul]; omega]
    · rintro (h | ⟨v, hv, h₁, h₂⟩)
      · exact Or.inl (Or.inl h)
      · by_cases h4 : v < 4
        · refine Or.inl (Or.inr ⟨v, h4, h₁, h₂, ?_⟩)
          have : v * n ≤ 3 * n := Nat.mul_le_mul_right n (by omega)
          rw [show 4 * n = 3 * n + n by omega]
          omega
        · refine Or.inr ⟨v - 4, by omega, ?_, ?_⟩
          · rwa [show 4 + (y * n + (v - 4)) = y * n + v by omega]
          · have : (v - 4) * n + 4 * n = v * n := by
              rw [← Nat.add_mul, Nat.sub_add_cancel (by omega)]
            rwa [show 4 * n + ((v - 4) * n + i) = v * n + i by omega]

/-- The product of block matrices: block `y` is the union of the blocks `v` of `B` over the
bits `v` of block `y` of `A`. -/
def matMul (n A B : ℕ) : ℕ :=
  mulOr n (ones n) (Nat.div (Nat.add n 3) 4) A (Nat.land B (full (Nat.mul n n))) 0

theorem mul_add_lt_mul {n x j : ℕ} (hx : x < n) (hj : j < n) : x * n + j < n * n := by
  have := Nat.mul_le_mul_right n (Nat.succ_le_of_lt hx)
  rw [Nat.succ_mul] at this
  omega

theorem testBit_blk_matMul {n A B y i : ℕ} (hy : y < n) :
    (blk n (matMul n A B) y).testBit i = true ↔
      ∃ v, (blk n A y).testBit v = true ∧ (blk n B v).testBit i = true := by
  rw [testBit_blk]
  by_cases hi : i < n
  · rw [decide_eq_true hi, Bool.true_and]
    change (mulOr n (ones n) ((n + 3) / 4) A (B &&& full (n * n)) 0).testBit (y * n + i) = true
      ↔ _
    rw [testBit_mulOr hy hi, Nat.zero_testBit]
    simp only [testBit_blk, Nat.testBit_and, testBit_full, Bool.and_eq_true, decide_eq_true_eq]
    constructor
    · rintro (h | ⟨v, -, h₁, h₂, h₃⟩)
      · exact absurd h (by decide)
      · have hv : v < n := by
          by_contra hv
          have := Nat.mul_le_mul_right n (not_lt.mp hv)
          omega
        exact ⟨v, ⟨hv, h₁⟩, hi, h₂⟩
    · rintro ⟨v, ⟨hv, h₁⟩, -, h₂⟩
      exact Or.inr ⟨v, by omega, h₁, h₂, mul_add_lt_mul hv hi⟩
  · rw [decide_eq_false hi, Bool.false_and]
    simp only [Bool.false_eq_true, false_iff, not_exists, not_and]
    intro v _ h
    exact hi (lt_of_testBit_blk h)

/-- Bit `j` of block `x` of the complement `full (n * n) ^^^ X`, for points `x` and `j`. -/
theorem testBit_blk_xor_full {n X x j : ℕ} (hx : x < n) (hj : j < n) :
    (blk n (Nat.xor (full (Nat.mul n n)) X) x).testBit j = !(blk n X x).testBit j := by
  change (blk n (full (n * n) ^^^ X) x).testBit j = _
  rw [testBit_blk, testBit_blk, Nat.testBit_xor, testBit_full, decide_eq_true hj,
    decide_eq_true (mul_add_lt_mul hx hj), Bool.true_and, Bool.true_and, Bool.true_xor]

theorem testBit_blk_lor (n X Y x j : ℕ) :
    (blk n (Nat.lor X Y) x).testBit j = ((blk n X x).testBit j || (blk n Y x).testBit j) := by
  change (blk n (X ||| Y) x).testBit j = _
  rw [testBit_blk, testBit_blk, testBit_blk, Nat.testBit_or]
  cases decide (j < n) <;> rfl

theorem testBit_blk_land (n X Y x j : ℕ) :
    (blk n (Nat.land X Y) x).testBit j = ((blk n X x).testBit j && (blk n Y x).testBit j) := by
  change (blk n (X &&& Y) x).testBit j = _
  rw [testBit_blk, testBit_blk, testBit_blk, Nat.testBit_and]
  cases decide (j < n) <;> rfl

theorem sat_diff {n S X : ℕ} {f : ℕ → ℕ} (hS : Sat n S f)
    (hX : ∀ y < n, (blk n X y).testBit (f y) = false) : Sat n (diff S X) f := by
  intro y hy
  have h₁ := hS y hy
  have h₂ := hX y hy
  rw [testBit_blk] at h₁ h₂ ⊢
  rw [testBit_diff]
  rw [Bool.and_eq_true, decide_eq_true_eq] at h₁
  rw [decide_eq_true h₁.1, Bool.true_and] at h₂ ⊢
  rw [h₁.2, h₂]
  rfl

/-- A number whose bits `a` and `b` are set, and which shares no bit with its predecessor, has
`a = b`. -/
theorem eq_of_land_pred_eq_zero {s a b : ℕ} (h : s &&& (s - 1) = 0) (ha : s.testBit a = true)
    (hb : s.testBit b = true) : a = b := by
  wlog hab : a ≤ b generalizing a b
  · exact (this hb ha (by omega)).symm
  by_contra hne
  have hlt : a < b := lt_of_le_of_ne hab hne
  have hdecomp := Nat.div_add_mod s (2 ^ (a + 1))
  have hr : s % 2 ^ (a + 1) ≠ 0 := by
    intro h0
    have := Nat.testBit_mod_two_pow s (a + 1) a
    rw [h0, Nat.zero_testBit, decide_eq_true (Nat.lt_succ_self a), ha] at this
    exact absurd this (by decide)
  have hrlt : s % 2 ^ (a + 1) - 1 < 2 ^ (a + 1) :=
    lt_of_le_of_lt (Nat.sub_le _ _) (Nat.mod_lt _ (Nat.two_pow_pos _))
  have hpred : s - 1 = 2 ^ (a + 1) * (s / 2 ^ (a + 1)) + (s % 2 ^ (a + 1) - 1) := by omega
  have h1 : (s - 1).testBit b = true := by
    rw [hpred, Nat.testBit_two_pow_mul_add _ hrlt]
    split_ifs with hb'
    · omega
    · rw [Nat.testBit_div_two_pow, Nat.sub_add_cancel (by omega), hb]
  have := congrArg (Nat.testBit · b) h
  simp only [Nat.testBit_and, hb, h1, Bool.and_self, Nat.zero_testBit] at this
  exact absurd this (by decide)

/-- Whether `p i` holds for every `i < k`. -/
def natAll (p : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | k + 1 => p k && natAll p k

theorem natAll_sound {p : ℕ → Bool} : ∀ {k : ℕ}, natAll p k = true → ∀ i < k, p i = true
  | 0, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | k + 1, h, i, hi => by
    rw [natAll, Bool.and_eq_true] at h
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact natAll_sound h.2 i hi
    · exact h.1

/-- Whether some block `i < k` of `S` is `0`. -/
def hasZero (n S : ℕ) : ℕ → Bool
  | 0 => false
  | k + 1 => Nat.beq (blk n S k) 0 || hasZero n S k

theorem not_sat_of_hasZero {n S : ℕ} {f : ℕ → ℕ} (hS : Sat n S f) :
    ∀ {k : ℕ}, k ≤ n → hasZero n S k = false
  | 0, _ => rfl
  | k + 1, hk => by
    rw [hasZero, Bool.or_eq_false_iff]
    refine ⟨Bool.eq_false_iff.mpr fun h ↦ ?_, not_sat_of_hasZero hS (by omega)⟩
    have := hS k (by omega)
    rw [Nat.eq_of_beq_eq_true h, Nat.zero_testBit] at this
    exact absurd this (by decide)

/-- Entry `j` of a list of maps, if any. -/
def getMap : List (List ℕ) → ℕ → Option (List ℕ)
  | [], _ => none
  | a :: _, 0 => some a
  | _ :: l, j + 1 => getMap l j

theorem mem_of_getMap : ∀ {l : List (List ℕ)} {j : ℕ} {a : List ℕ}, getMap l j = some a → a ∈ l
  | [], _, _, h => by simp [getMap] at h
  | b :: _, 0, a, h => by
    simp only [getMap, Option.some.injEq] at h
    simp [h]
  | _ :: l, j + 1, a, h => List.mem_cons_of_mem _ (mem_of_getMap (l := l) (j := j) h)

/-- Entry `i` of a list, `0` past its end. -/
def getL : List ℕ → ℕ → ℕ
  | [], _ => 0
  | a :: _, 0 => a
  | _ :: l, i + 1 => getL l i

/-- The state with the single point `a` in block `x`, the next entry of the list in block
`x + 1`, and so on; images of `n` or more give empty blocks. -/
def encodeFrom (n : ℕ) : ℕ → List ℕ → ℕ
  | _, [] => 0
  | x, a :: l => Nat.lor (Nat.shiftLeft (Nat.land (Nat.shiftLeft 1 a) (full n)) (Nat.mul x n))
      (encodeFrom n (Nat.succ x) l)

theorem eq_of_testBit_encodeFrom {n b : ℕ} (hb : b < n) :
    ∀ (l : List ℕ) (x j : ℕ), (encodeFrom n x l).testBit (j * n + b) = true →
      x ≤ j ∧ getL l (j - x) = b
  | [], _, _, h => by simp [encodeFrom] at h
  | a :: l, x, j, h => by
    change ((((1 <<< a) &&& full n) <<< (x * n)) ||| encodeFrom n (x + 1) l).testBit _ = true
      at h
    rw [Nat.testBit_or, Bool.or_eq_true,
      testBit_shiftLeft_block (Nat.and_lt_two_pow _ (full_lt n)) hb] at h
    rcases h with h | h
    · rw [Bool.and_eq_true, decide_eq_true_eq, Nat.testBit_and, Bool.and_eq_true,
        Nat.one_shiftLeft, Nat.testBit_two_pow, decide_eq_true_eq] at h
      obtain ⟨rfl, h, -⟩ := h
      exact ⟨le_rfl, by rw [Nat.sub_self]; exact h⟩
    · obtain ⟨hx, hg⟩ := eq_of_testBit_encodeFrom hb l (x + 1) j h
      refine ⟨by omega, ?_⟩
      rw [show j - x = j - (x + 1) + 1 by omega]
      exact hg

/-- The single-point state of the map sending `i` to entry `i` of `g`. -/
def encodeMap (n : ℕ) (g : List ℕ) : ℕ := encodeFrom n 0 g

theorem eq_of_sat_encodeMap {n : ℕ} {g : List ℕ} {f : ℕ → ℕ} (h : Sat n (encodeMap n g) f)
    {i : ℕ} (hi : i < n) : f i = getL g i := by
  have := h i hi
  rw [testBit_blk, Bool.and_eq_true, decide_eq_true_eq] at this
  have := (eq_of_testBit_encodeFrom this.1 g 0 i this.2).2
  rw [Nat.sub_zero] at this
  exact this.symm

/-! ### The checker -/

/-- The data of a search. -/
structure Problem where
  /-- The number of points. -/
  n : ℕ
  /-- Bit `i` of block `j` is set exactly when `i ≤ j`. -/
  downs : ℕ
  /-- Bit `j` of block `i` is set exactly when `i ≤ j` (checked). -/
  ups : ℕ
  /-- The covering pairs, recorded with the problem; propagation runs along all comparable
  pairs and does not read them. -/
  edges : List (ℕ × ℕ)
  /-- Whether the maps searched for are injective and reflect the order. -/
  strict : Bool
  /-- The maps a leaf may accept, as lists of images. -/
  accepted : List (List ℕ)
  /-- The maximal number of sweeps in one propagation. -/
  fuel : ℕ

namespace Problem

variable (P : Problem)

/-- The relation `i ≤ j` read from the blocks. -/
def Rel (i j : ℕ) : Prop := (blk P.n P.downs j).testBit i = true

/-- The matrix of the pairs of distinct points. -/
def neMat : ℕ := buildState P.n (fun y ↦ Nat.xor (full P.n) (Nat.shiftLeft 1 y)) P.n

/-- The matrix of the pairs of incomparable points. -/
def incMat : ℕ := Nat.xor (full (Nat.mul P.n P.n)) (Nat.lor P.downs P.ups)

/-- Narrow the domain of each point `y` to the points above some point of the domain of each
point `x ≤ y`: remove the points outside the up set of the domain of `x`. -/
def upStep (S : ℕ) : ℕ :=
  diff S (matMul P.n P.downs (Nat.xor (full (Nat.mul P.n P.n)) (matMul P.n S P.ups)))

/-- Narrow the domain of each point `x` to the points below some point of the domain of each
point `y ≥ x`. -/
def downStep (S : ℕ) : ℕ :=
  diff S (matMul P.n P.ups (Nat.xor (full (Nat.mul P.n P.n)) (matMul P.n S P.downs)))

/-- Whether `s` has exactly one bit. -/
def isSingle (s : ℕ) : Bool := !Nat.beq s 0 && Nat.beq (Nat.land s (Nat.sub s 1)) 0

/-- The full blocks of the points whose domain is a single point. -/
def singleBlocks (S : ℕ) : ℕ :=
  buildState P.n (fun x ↦ cond (isSingle (blk P.n S x)) (full P.n) 0) P.n

/-- Strict narrowing given the blocks `K` of the points whose domain is a single point: the
domain of each point `y` loses the images of the other such points, and the points comparable
with the image of each such point incomparable with `y`. -/
def strictWith (S K : ℕ) : ℕ :=
  diff S (Nat.lor (matMul P.n P.neMat K)
    (matMul P.n P.incMat (matMul P.n K (Nat.lor P.ups P.downs))))

/-- Strict narrowing from the points whose domain is a single point. -/
def strictStep (S : ℕ) : ℕ := P.strictWith S (Nat.land S (P.singleBlocks S))

/-- One sweep of propagation. -/
def sweep (S : ℕ) : ℕ :=
  cond P.strict (P.strictStep (P.downStep (P.upStep S))) (P.downStep (P.upStep S))

/-- Sweep until `p` holds or nothing changes, at most `k` times. -/
def propagate (p : ℕ → Bool) : ℕ → ℕ → ℕ
  | 0, S => S
  | k + 1, S => cond (p S) S (cond (Nat.beq (P.sweep S) S) S (propagate p k (P.sweep S)))

/-- Check a certificate from the state `S`, returning the unread tokens. The first argument
bounds the depth of the tree. Propagation stops early at a leaf as soon as the leaf's condition
holds. -/
def check : ℕ → ℕ → List ℕ → Option (List ℕ)
  | 0, _, _ => none
  | _ + 1, _, [] => none
  | k + 1, S, t :: rest =>
    cond (Nat.beq t 0)
      (cond (hasZero P.n (P.propagate (fun T ↦ hasZero P.n T P.n) P.fuel S) P.n) (some rest)
        none) <|
    cond (Nat.beq t 1)
      (match rest with
        | j :: rest' =>
          match getMap P.accepted j with
          | some g =>
            cond (Nat.beq (P.propagate (fun T ↦ Nat.beq T (encodeMap P.n g)) P.fuel S)
              (encodeMap P.n g)) (some rest') none
          | none => none
        | [] => none) <|
    cond (Nat.beq t 2)
      (match rest with
        | x :: v :: rest' =>
          match check k (andBlk P.n (P.propagate (fun _ ↦ false) P.fuel S) x (Nat.shiftLeft 1 v))
              rest' with
          | some r =>
            check k (diffBlk P.n (P.propagate (fun _ ↦ false) P.fuel S) x (Nat.shiftLeft 1 v)) r
          | none => none
        | _ => none)
      none

/-- Check the transpose one column at a time. Pad each down-set to width
`n + 1`, so bit `w` of an up-set repeated at stride `n` aligns with
the first bit of padded row `w`. -/
def upsValid : Bool :=
  let rows := buildState (P.n + 1) (blk P.n P.downs) P.n
  let mask := buildState (P.n + 1) (fun _ ↦ 1) P.n
  natAll (fun v ↦ Nat.beq ((rows >>> v) &&& mask)
    ((ones P.n * blk P.n P.ups v) &&& mask)) P.n

/-- Run a certificate from the state `S`: the blocks are well formed and the whole certificate
checks. -/
def run (S : ℕ) (tokens : List ℕ) : Bool :=
  Nat.blt P.downs (Nat.pow 2 (Nat.mul P.n P.n)) && P.upsValid &&
    match P.check (tokens.length + 1) S tokens with
    | some [] => true
    | _ => false

/-! ### Soundness -/

/-- The maps a search covers: order-preserving self-maps of the points, which in strict mode are
also injective and reflect the order. -/
structure Admissible (f : ℕ → ℕ) : Prop where
  lt : ∀ i < P.n, f i < P.n
  mono : ∀ i j, P.Rel i j → P.Rel (f i) (f j)
  reflect : P.strict = true → ∀ i j, i < P.n → j < P.n → P.Rel (f i) (f j) → P.Rel i j
  inj : P.strict = true → ∀ i j, i < P.n → j < P.n → f i = f j → i = j

variable {P}

theorem rel_lt (hwf : P.downs < 2 ^ (P.n * P.n)) {i j : ℕ} (h : P.Rel i j) :
    i < P.n ∧ j < P.n := by
  refine ⟨lt_of_testBit_blk h, ?_⟩
  by_contra hj
  have hi := lt_of_testBit_blk h
  unfold Rel at h
  rw [testBit_blk, decide_eq_true hi, Bool.true_and,
    Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hwf (Nat.pow_le_pow_right Nat.zero_lt_two ?_))] at h
  · exact absurd h (by decide)
  · exact (Nat.mul_le_mul_right P.n (not_lt.mp hj)).trans (Nat.le_add_right _ _)

theorem ups_spec (hups : P.upsValid = true) {v w : ℕ} (hv : v < P.n) (hw : w < P.n) :
    (blk P.n P.ups v).testBit w = (blk P.n P.downs w).testBit v := by
  have eq := Nat.beq_eq.mp (natAll_sound hups v hv)
  have bitEq := congrArg (fun x : ℕ ↦ x.testBit (w * (P.n + 1))) eq
  have mask : (buildState (P.n + 1) (fun _ ↦ 1) P.n).testBit (w * (P.n + 1)) = true := by
    simpa [hw] using testBit_buildState_block (fun _ ↦ 1)
      (x := w) (Nat.zero_lt_succ P.n) P.n
  rw [Nat.testBit_land, Nat.testBit_land, mask, Bool.and_true, Bool.and_true,
    Nat.testBit_shiftRight, Nat.add_comm v, testBit_buildState_block _ (Nat.lt_succ_of_lt hv),
    decide_eq_true hw, Bool.true_and, Nat.mul_succ, testBit_mul_block (blk_lt _ _ _) hw w _
      (fun _ h ↦ mod_eq_zero_of_testBit_ones h), testBit_ones_mul hw, Bool.true_and] at bitEq
  exact bitEq.symm

section Sound

variable {f : ℕ → ℕ} (hwf : P.downs < 2 ^ (P.n * P.n)) (hups : P.upsValid = true)
  (hf : P.Admissible f)
include hwf hups hf

theorem sat_upStep {S : ℕ} (hS : Sat P.n S f) : Sat P.n (P.upStep S) f := by
  refine sat_diff hS fun y hy ↦ Bool.eq_false_iff.mpr fun h ↦ ?_
  obtain ⟨x, hxy, hx⟩ := (testBit_blk_matMul hy).1 h
  have hrel : P.Rel x y := hxy
  have hxn := (rel_lt hwf hrel).1
  have hm := hf.mono _ _ hrel
  obtain ⟨hfx, hfy⟩ := rel_lt hwf hm
  rw [testBit_blk_xor_full hxn hfy,
    (testBit_blk_matMul hxn).2 ⟨f x, hS x hxn, by rw [ups_spec hups hfx hfy]; exact hm⟩] at hx
  exact absurd hx (by decide)

theorem sat_downStep {S : ℕ} (hS : Sat P.n S f) : Sat P.n (P.downStep S) f := by
  refine sat_diff hS fun x hx ↦ Bool.eq_false_iff.mpr fun h ↦ ?_
  obtain ⟨y, hxy, hy⟩ := (testBit_blk_matMul hx).1 h
  have hyn := lt_of_testBit_blk hxy
  have hrel : P.Rel x y := by rw [ups_spec hups hx hyn] at hxy; exact hxy
  have hm := hf.mono _ _ hrel
  obtain ⟨hfx, hfy⟩ := rel_lt hwf hm
  rw [testBit_blk_xor_full hyn hfx, (testBit_blk_matMul hyn).2 ⟨f y, hS y hyn, hm⟩] at hy
  exact absurd hy (by decide)

omit hwf in
theorem sat_strictWith (hs : P.strict = true) {S K : ℕ} (hS : Sat P.n S f)
    (hK : ∀ x < P.n, ∀ w, (blk P.n K x).testBit w = true → w = f x) :
    Sat P.n (P.strictWith S K) f := by
  refine sat_diff hS fun y hy ↦ ?_
  have hfy := hf.lt y hy
  rw [testBit_blk_lor, Bool.or_eq_false_iff]
  constructor
  · refine Bool.eq_false_iff.mpr fun h ↦ ?_
    obtain ⟨x, hne, hk⟩ := (testBit_blk_matMul hy).1 h
    have hxn := lt_of_testBit_blk hne
    rw [neMat, testBit_blk_buildState, decide_eq_true hxn, decide_eq_true hy, Bool.true_and,
      Bool.true_and] at hne
    change (full P.n ^^^ 1 <<< y).testBit x = true at hne
    rw [Nat.testBit_xor, testBit_full, decide_eq_true hxn, Nat.one_shiftLeft,
      Nat.testBit_two_pow] at hne
    have hyx : y ≠ x := fun h ↦ by rw [h, decide_eq_true rfl] at hne; exact absurd hne (by decide)
    exact hyx (hf.inj hs y x hy hxn (hK x hxn _ hk))
  · refine Bool.eq_false_iff.mpr fun h ↦ ?_
    obtain ⟨x, hinc, hw⟩ := (testBit_blk_matMul hy).1 h
    have hxn := lt_of_testBit_blk hinc
    obtain ⟨w, hkw, hud⟩ := (testBit_blk_matMul hxn).1 hw
    rw [hK x hxn w hkw] at hud
    have hfx := hf.lt x hxn
    unfold incMat at hinc
    rw [testBit_blk_xor_full hy hxn, testBit_blk_lor, ups_spec hups hy hxn] at hinc
    rw [testBit_blk_lor, ups_spec hups hfx hfy] at hud
    simp only [Bool.not_eq_true', Bool.or_eq_false_iff] at hinc
    rw [Bool.or_eq_true] at hud
    rcases hud with hud | hud
    · have := hf.reflect hs x y hxn hy hud
      rw [Rel, hinc.1] at this
      exact absurd this (by decide)
    · have := hf.reflect hs y x hy hxn hud
      rw [Rel, hinc.2] at this
      exact absurd this (by decide)

omit hwf in
theorem sat_strictStep (hs : P.strict = true) {S : ℕ} (hS : Sat P.n S f) :
    Sat P.n (P.strictStep S) f := by
  refine sat_strictWith hups hf hs hS fun x hx w hw ↦ ?_
  rw [testBit_blk_land, Bool.and_eq_true] at hw
  have hb := hw.2
  rw [singleBlocks, testBit_blk_buildState, decide_eq_true hx, Bool.and_true] at hb
  cases h : isSingle (blk P.n S x)
  · rw [h] at hb
    simp at hb
  unfold isSingle at h
  rw [Bool.and_eq_true, Nat.beq_eq] at h
  exact eq_of_land_pred_eq_zero h.2 hw.1 (hS x hx)

theorem sat_sweep {S : ℕ} (hS : Sat P.n S f) : Sat P.n (P.sweep S) f := by
  have h := sat_downStep hwf hups hf (sat_upStep hwf hups hf hS)
  unfold sweep
  cases hs : P.strict
  · exact h
  · exact sat_strictStep hups hf hs h

theorem sat_propagate (p : ℕ → Bool) :
    ∀ (k : ℕ) {S : ℕ}, Sat P.n S f → Sat P.n (P.propagate p k S) f
  | 0, _, hS => hS
  | k + 1, S, hS => by
    unfold propagate
    cases p S
    · cases Nat.beq (P.sweep S) S
      · exact sat_propagate p k (sat_sweep hwf hups hf hS)
      · exact hS
    · exact hS

/-- A checked certificate covers every admissible map in its starting state. -/
theorem check_sound : ∀ (k S : ℕ) (tokens rest : List ℕ), P.check k S tokens = some rest →
    Sat P.n S f → ∃ g ∈ P.accepted, Sat P.n (encodeMap P.n g) f
  | 0, _, _, _, h, _ => by simp [check] at h
  | _ + 1, _, [], _, h, _ => by simp [check] at h
  | k + 1, S, t :: rest, rest₀, h, hS => by
    have hE (p : ℕ → Bool) := sat_propagate hwf hups hf p P.fuel hS
    unfold check at h
    cases ht0 : Nat.beq t 0
    · rw [ht0, Bool.cond_false] at h
      cases ht1 : Nat.beq t 1
      · rw [ht1, Bool.cond_false] at h
        cases ht2 : Nat.beq t 2
        · rw [ht2, Bool.cond_false] at h
          exact absurd h (by simp)
        rw [ht2, Bool.cond_true] at h
        match rest, h with
        | x :: v :: rest', h =>
          simp only at h
          cases hl : P.check k
              (andBlk P.n (P.propagate (fun _ ↦ false) P.fuel S) x (Nat.shiftLeft 1 v)) rest'
          · rw [hl] at h
            exact absurd h (by simp)
          rw [hl] at h
          by_cases hfx : f x = v
          · exact check_sound k _ _ _ hl (sat_andBlk (hE _) fun _ ↦ by
              change (1 <<< v).testBit (f x) = true
              rw [Nat.one_shiftLeft, Nat.testBit_two_pow, hfx, decide_eq_true rfl])
          · exact check_sound k _ _ _ h (sat_diffBlk (hE _) fun _ ↦ by
              change (1 <<< v).testBit (f x) = false
              rw [Nat.one_shiftLeft, Nat.testBit_two_pow, decide_eq_false (Ne.symm hfx)])
        | [], h => exact absurd h (by simp)
        | [_], h => exact absurd h (by simp)
      rw [ht1, Bool.cond_true] at h
      match rest, h with
      | j :: rest', h =>
        simp only at h
        cases hg : getMap P.accepted j
        · rw [hg] at h
          exact absurd h (by simp)
        rename_i g
        rw [hg] at h
        simp only at h
        cases hG : Nat.beq (P.propagate (fun T ↦ Nat.beq T (encodeMap P.n g)) P.fuel S)
          (encodeMap P.n g)
        · rw [hG, Bool.cond_false] at h
          exact absurd h (by simp)
        refine ⟨g, mem_of_getMap hg, ?_⟩
        rw [← Nat.eq_of_beq_eq_true hG]
        exact hE _
      | [], h => exact absurd h (by simp)
    · rw [ht0, Bool.cond_true] at h
      rw [not_sat_of_hasZero (hE _) le_rfl, Bool.cond_false] at h
      exact absurd h (by simp)

end Sound

/-- **Soundness of the checker.** If a certificate runs from the state `S`, every admissible map
in `S` agrees on the points with one of the accepted maps. -/
theorem run_sound {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) {f : ℕ → ℕ}
    (hf : P.Admissible f) (hS : Sat P.n S f) :
    ∃ g ∈ P.accepted, ∀ i < P.n, f i = getL g i := by
  unfold run at h
  rw [Bool.and_eq_true, Bool.and_eq_true] at h
  obtain ⟨⟨hwf, hups⟩, h⟩ := h
  have hwf : P.downs < 2 ^ (P.n * P.n) := by
    rw [Nat.blt_eq] at hwf
    exact hwf
  split at h
  · obtain ⟨g, hg, hsat⟩ := check_sound hwf hups hf _ _ _ _ (by assumption) hS
    exact ⟨g, hg, fun i hi ↦ eq_of_sat_encodeMap hsat hi⟩
  · exact absurd h (by decide)

/-- The relation read from well-formed blocks is between points. -/
theorem rel_lt_of_run {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) {i j : ℕ}
    (hij : P.Rel i j) : i < P.n ∧ j < P.n := by
  unfold run at h
  rw [Bool.and_eq_true, Bool.and_eq_true, Nat.blt_eq] at h
  exact rel_lt h.1.1 hij

/-- `ups` transposes `downs` when a certificate runs. -/
theorem ups_spec_of_run {S : ℕ} {tokens : List ℕ} (h : P.run S tokens = true) {v w : ℕ}
    (hv : v < P.n) (hw : w < P.n) :
    (blk P.n P.ups v).testBit w = (blk P.n P.downs w).testBit v := by
  unfold run at h
  rw [Bool.and_eq_true, Bool.and_eq_true] at h
  exact ups_spec h.1.2 hv hw

end Problem

end TopologyByExample.FinitePoset.MapSearch
