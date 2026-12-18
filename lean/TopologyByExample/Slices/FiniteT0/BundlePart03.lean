/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart03`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.MapSearch
section _Consolidated_001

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
      simp only [lt_self_iff_false, decide_false, Bool.false_and, decide_true, Bool.true_and,
          Bool.false_or, lt_add_iff_pos_right, Order.lt_one_iff]
    · by_cases h' : x < k
      · simp only [h', decide_true, Bool.true_and, h, decide_false, Bool.false_and, Bool.or_false,
          Nat.lt_succ_of_lt h']
      · simp only [h', decide_false, Bool.false_and, h, Bool.or_self, show ¬x < k + 1 by omega]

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
  · simp only [ones, buildState, Nat.zero_testBit, Bool.false_eq_true] at h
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
    · simp only [zero_mul, Order.lt_two_iff, zero_le, pow_pos]
    · simpa only [one_mul] using hm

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
    · exact Or.inr ⟨0, by omega, by simpa only [add_zero, zero_mul, zero_add] using h⟩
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
  | 0, A, B, acc => by simp only [mulOr, mul_zero, not_lt_zero, false_and, exists_const, or_false]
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
  | [], _, _, h => by simp only [getMap, reduceCtorEq] at h
  | b :: _, 0, a, h => by
    simp only [getMap, Option.some.injEq] at h
    simp only [h, List.mem_cons, true_or]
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
  | [], _, _, h => by simp only [encodeFrom, Nat.zero_testBit, Bool.false_eq_true] at h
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
    simp only [cond_eq_ite, Bool.false_eq_true, ↓reduceIte, Nat.zero_testBit, Bool.and_false] at hb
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
  | 0, _, _, _, h, _ => by simp only [check, reduceCtorEq] at h
  | _ + 1, _, [], _, h, _ => by simp only [check, reduceCtorEq] at h
  | k + 1, S, t :: rest, rest₀, h, hS => by
    have hE (p : ℕ → Bool) := sat_propagate hwf hups hf p P.fuel hS
    unfold check at h
    cases ht0 : Nat.beq t 0
    · rw [ht0, Bool.cond_false] at h
      cases ht1 : Nat.beq t 1
      · rw [ht1, Bool.cond_false] at h
        cases ht2 : Nat.beq t 2
        · rw [ht2, Bool.cond_false] at h
          exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
        rw [ht2, Bool.cond_true] at h
        match rest, h with
        | x :: v :: rest', h =>
          simp only at h
          cases hl : P.check k
              (andBlk P.n (P.propagate (fun _ ↦ false) P.fuel S) x (Nat.shiftLeft 1 v)) rest'
          · rw [hl] at h
            exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
          rw [hl] at h
          by_cases hfx : f x = v
          · exact check_sound k _ _ _ hl (sat_andBlk (hE _) fun _ ↦ by
              change (1 <<< v).testBit (f x) = true
              rw [Nat.one_shiftLeft, Nat.testBit_two_pow, hfx, decide_eq_true rfl])
          · exact check_sound k _ _ _ h (sat_diffBlk (hE _) fun _ ↦ by
              change (1 <<< v).testBit (f x) = false
              rw [Nat.one_shiftLeft, Nat.testBit_two_pow, decide_eq_false (Ne.symm hfx)])
        | [], h => exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
        | [_], h => exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
      rw [ht1, Bool.cond_true] at h
      match rest, h with
      | j :: rest', h =>
        simp only at h
        cases hg : getMap P.accepted j
        · rw [hg] at h
          exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
        rename_i g
        rw [hg] at h
        simp only at h
        cases hG : Nat.beq (P.propagate (fun T ↦ Nat.beq T (encodeMap P.n g)) P.fuel S)
          (encodeMap P.n g)
        · rw [hG, Bool.cond_false] at h
          exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
        refine ⟨g, mem_of_getMap hg, ?_⟩
        rw [← Nat.eq_of_beq_eq_true hG]
        exact hE _
      | [], h => exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
    · rw [ht0, Bool.cond_true] at h
      rw [not_sat_of_hasZero (hE _) le_rfl, Bool.cond_false] at h
      exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])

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

end

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.Maps
section _Consolidated_002

/-!
# Order-theoretic tests for maps of finite spaces

For the topology of upper sets, finite quantification over functions and permutations suffices
to decide the fixed-point and symmetry properties used in the finite-space search.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

variable {α : Type*} [Preorder α]

/-- Every order-preserving endomap fixes a point. -/
def OrderFixedPointProperty (α : Type*) [Preorder α] : Prop :=
  ∀ f : α → α, (∀ a b, a ≤ b → f a ≤ f b) → ∃ a, f a = a

/-- The permutation preserves and reflects the order. -/
def PreservesOrder (e : Equiv.Perm α) : Prop :=
  ∀ a b, e a ≤ e b ↔ a ≤ b

/-- The inverse of an order automorphism is an order automorphism. -/
theorem PreservesOrder.symm {e : Equiv.Perm α} (he : PreservesOrder e) :
    PreservesOrder e.symm := fun a b ↦ by
  rw [← he, Equiv.apply_symm_apply, Equiv.apply_symm_apply]

/-- Every order-preserving and order-reflecting permutation fixes a point. -/
def OrderAutomorphismFixedPointProperty (α : Type*) [Preorder α] : Prop :=
  ∀ e : Equiv.Perm α, PreservesOrder e → ∃ a, e a = a

/-- Every order automorphism fixes every point. -/
def OrderRigid (α : Type*) [Preorder α] : Prop :=
  ∀ e : Equiv.Perm α, PreservesOrder e → ∀ a, e a = a

/-- All order automorphisms commute. -/
def OrderAutomorphismsCommute (α : Type*) [Preorder α] : Prop :=
  ∀ e f : Equiv.Perm α, PreservesOrder e → PreservesOrder f → ∀ a, e (f a) = f (e a)

section Decidable

variable [Fintype α] [DecidableEq α] [DecidableLE α]

instance (e : Equiv.Perm α) : Decidable (PreservesOrder e) := by
  unfold PreservesOrder
  infer_instance

instance : Decidable (OrderFixedPointProperty α) := by
  unfold OrderFixedPointProperty
  infer_instance

instance : Decidable (OrderAutomorphismFixedPointProperty α) := by
  unfold OrderAutomorphismFixedPointProperty
  infer_instance

instance : Decidable (OrderRigid α) := by
  unfold OrderRigid
  infer_instance

instance : Decidable (OrderAutomorphismsCommute α) := by
  unfold OrderAutomorphismsCommute
  infer_instance

end Decidable

section UpperSet

variable [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A homeomorphism in the upper set topology preserves and reflects the order. -/
theorem preservesOrder_toEquiv (e : α ≃ₜ α) : PreservesOrder e.toEquiv := by
  intro a b
  have forward : Monotone (e : α → α) :=
    Topology.IsUpperSet.monotone_iff_continuous.mpr e.continuous_toFun
  have backward : Monotone (e.symm : α → α) :=
    Topology.IsUpperSet.monotone_iff_continuous.mpr e.symm.continuous_toFun
  refine ⟨fun h ↦ ?_, fun h ↦ forward h⟩
  change e a ≤ e b at h
  simpa only [e.symm_apply_apply] using backward h

/-- An order-preserving and order-reflecting permutation is a homeomorphism. -/
def toHomeomorph (e : Equiv.Perm α) (h : PreservesOrder e) : α ≃ₜ α where
  toEquiv := e
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ hab ↦
    (h _ _).mpr hab
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun a b hab ↦
    (h (e.symm a) (e.symm b)).mp (by simpa only [e.apply_symm_apply])

/-- The topological fixed-point property is the test over monotone self-maps. -/
theorem fixedPointProperty_iff : FixedPointProperty α ↔ OrderFixedPointProperty α := by
  constructor
  · intro h f hf
    exact h.out f (Topology.IsUpperSet.monotone_iff_continuous.mp fun a b ↦ hf a b)
  · intro h
    exact ⟨fun f hf ↦ h f fun _ _ hab ↦
      (Topology.IsUpperSet.monotone_iff_continuous.mpr hf) hab⟩

/-- The homeomorphism fixed-point property is the test over order automorphisms. -/
theorem homeomorphismFixedPointProperty_iff :
    HomeomorphismFixedPointProperty α ↔ OrderAutomorphismFixedPointProperty α := by
  constructor
  · intro h e he
    exact h.out (toHomeomorph e he)
  · exact fun h ↦ ⟨fun e ↦ h e.toEquiv (preservesOrder_toEquiv e)⟩

/-- Topological rigidity is equivalent to having only the identity order automorphism. -/
theorem rigidSpace_iff : RigidSpace α ↔ OrderRigid α := by
  constructor
  · intro h e he a
    exact DFunLike.congr_fun (h.out (toHomeomorph e he)) a
  · exact fun h ↦ ⟨fun e ↦ Homeomorph.ext (h e.toEquiv (preservesOrder_toEquiv e))⟩

/-- An abelian homeomorphism group is equivalent to commuting order automorphisms. -/
theorem abelianHomeomorphismGroup_iff :
    AbelianHomeomorphismGroup α ↔ OrderAutomorphismsCommute α := by
  constructor
  · intro h e f he hf a
    exact DFunLike.congr_fun (h.out (toHomeomorph f hf) (toHomeomorph e he)) a
  · intro h
    exact ⟨fun e f ↦ Homeomorph.ext
      (h f.toEquiv e.toEquiv (preservesOrder_toEquiv f) (preservesOrder_toEquiv e))⟩

end UpperSet

example : FixedPointProperty (WithUpperSet (Fin 2)) := by
  apply fixedPointProperty_iff.mpr
  change OrderFixedPointProperty (Fin 2)
  decide

example : ¬ FixedPointProperty (WithUpperSet (Fin 0)) := by
  rw [fixedPointProperty_iff]
  change ¬ OrderFixedPointProperty (Fin 0)
  decide

end TopologyByExample.FinitePoset

end

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.Beat
section _Consolidated_003

/-!
# Removing beat points from finite spaces

Let `s` be a finite subposet of a partial order and `x` a beat point of `s`, witnessed by `y`.
The map sending `x` to `y` and fixing the other points is an order-preserving retraction of `s`
onto `s \ {x}` which is comparable with the identity. In the topology of upper sets, comparable
maps are homotopic relative to the set where they agree, so `s \ {x}` is a strong deformation
retract of `s`. For the fixed-point property comparability is also enough: a fixed point `p` of
`r ∘ f` satisfies `p = r (f p)`, which is comparable with `f p`, and iterating `f` from a point
comparable with its image reaches a fixed point.

A finset *dismantles* onto another if the second is reached from the first by removing beat
points one at a time. Dismantling is the shape of the certificates used for finite spaces:
`DismantlesAlong s l t` checks the list `l` of removed points, and is decidable.

## Main results

* `TopologyByExample.FinitePoset.orderFixedPointProperty_iff_of_retract`: the order fixed-point
  property passes between a finite poset and a retract along a retraction comparable with the
  identity.
* `TopologyByExample.FinitePoset.Dismantles.orderFixedPointProperty_iff`: dismantling preserves
  the order fixed-point property.
* `TopologyByExample.FinitePoset.Dismantles.homotopicRel`: dismantling `s` onto `t` gives a
  retraction `r` with `i ∘ r` homotopic to the identity relative to `t`.
* `TopologyByExample.FinitePoset.Dismantles.homotopyEquiv`: so `s` and `t` are homotopy
  equivalent.
* `TopologyByExample.FinitePoset.contractibleSpace_of_dismantles`,
  `admitsHSpaceStructure_of_dismantles`, `fixedPointProperty_of_dismantles`: a finite space that
  dismantles to a point is contractible, admits an H-space structure and has the fixed-point
  property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology ContinuousMap

section Order

variable {α : Type*} [PartialOrder α]

/-- A monotone self-map of a finite poset has a fixed point above any point below its image. -/
theorem exists_apply_eq_of_le_apply [Finite α] {f : α → α} (hf : Monotone f) {a : α}
    (ha : a ≤ f a) : ∃ b, f b = b := by
  let u : ℕ → α := fun n ↦ f^[n] a
  have hstep (n : ℕ) : f^[n] a ≤ f^[n + 1] a := by
    induction n with
    | zero => exact ha
    | succ n ih =>
      rw [Function.iterate_succ_apply' f (n + 1) a]
      conv_lhs => rw [Function.iterate_succ_apply']
      exact hf ih
  have hu : Monotone u := monotone_nat_of_le_succ hstep
  obtain ⟨n, m, hne, heq⟩ := Finite.exists_ne_map_eq_of_infinite u
  have key (n m : ℕ) (hnm : n < m) (heq : u n = u m) : f (u n) = u n := by
    have h1 : u n ≤ u (n + 1) := hu (Nat.le_succ n)
    have h2 : u (n + 1) ≤ u m := hu hnm
    have : u (n + 1) = f (u n) := Function.iterate_succ_apply' f n a
    rw [← this]
    exact le_antisymm (h2.trans heq.ge) h1
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨u n, key n m h heq⟩
  · exact ⟨u m, key m n h heq.symm⟩

/-- A monotone self-map of a finite poset has a fixed point below any point above its image. -/
theorem exists_apply_eq_of_apply_le [Finite α] {f : α → α} (hf : Monotone f) {a : α}
    (ha : f a ≤ a) : ∃ b, f b = b :=
  exists_apply_eq_of_le_apply (α := αᵒᵈ) (f := fun b ↦ OrderDual.toDual (f (OrderDual.ofDual b)))
    hf.dual (a := OrderDual.toDual a) ha

/-- The order fixed-point property passes between a finite subposet `s` and a subposet `t ⊆ s`
which is a retract of `s` along an order-preserving retraction comparable with the identity. -/
theorem orderFixedPointProperty_iff_of_retract {s t : Finset α} (hts : t ⊆ s) (r : α → α)
    (hmem : ∀ a ∈ s, r a ∈ t) (hfix : ∀ a ∈ t, r a = a)
    (hmono : ∀ a ∈ s, ∀ b ∈ s, a ≤ b → r a ≤ r b)
    (hcomp : ∀ a ∈ s, r a ≤ a ∨ a ≤ r a) :
    OrderFixedPointProperty s ↔ OrderFixedPointProperty t := by
  constructor
  · intro h g hg
    obtain ⟨p, hp⟩ := h (fun a ↦ ⟨g ⟨r a, hmem a a.property⟩, hts (g _).property⟩)
      (fun a b hab ↦ hg _ _ (hmono _ a.property _ b.property hab))
    have hpt : (p : α) ∈ t := by
      rw [← congrArg Subtype.val hp]
      exact (g _).property
    refine ⟨⟨p, hpt⟩, Subtype.ext ?_⟩
    have hv := congrArg Subtype.val hp
    have hr : (⟨r p, hmem p p.property⟩ : t) = ⟨p, hpt⟩ := Subtype.ext (hfix _ hpt)
    rw [hr] at hv
    exact hv
  · intro h f hf
    obtain ⟨p, hp⟩ := h (fun a ↦ ⟨r (f ⟨a, hts a.property⟩), hmem _ (f _).property⟩)
      (fun a b hab ↦ hmono _ (f _).property _ (f _).property (hf _ _ hab))
    let q : s := ⟨p, hts p.property⟩
    have hq : r (f q) = q := congrArg Subtype.val hp
    rcases hcomp _ (f q).property with h1 | h1
    · exact exists_apply_eq_of_le_apply (fun a b h ↦ hf a b h) (a := q)
        (show (q : α) ≤ f q from hq ▸ h1)
    · exact exists_apply_eq_of_apply_le (fun a b h ↦ hf a b h) (a := q)
        (show (f q : α) ≤ q from hq ▸ h1)

variable [DecidableEq α]

/-- Removing a beat point: the retraction sending the beat point to its witness preserves the
order on `s`, fixes `s \ {x}` and is comparable with the identity, uniformly in one
direction. -/
theorem exists_retract_of_isBeatPointIn {s : Finset α} {x : α} (h : IsBeatPointIn s x) :
    ∃ r : α → α, (∀ a ∈ s, r a ∈ s.erase x) ∧ (∀ a ∈ s.erase x, r a = a) ∧
      (∀ a ∈ s, ∀ b ∈ s, a ≤ b → r a ≤ r b) ∧
      ((∀ a ∈ s, r a ≤ a) ∨ (∀ a ∈ s, a ≤ r a)) := by
  rcases h with ⟨hx, y, hy, hyx, hmax⟩ | ⟨hx, y, hy, hxy, hmin⟩
  · refine ⟨fun a ↦ if a = x then y else a, ?_, ?_, ?_, Or.inl ?_⟩
    · intro a ha
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hyx.ne, hy⟩
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hax, ha⟩
    · intro a ha
      simp only [(Finset.mem_erase.1 ha).1, ↓reduceIte]
    · intro a ha b hb hab
      by_cases hax : a = x <;> by_cases hbx : b = x
      · simp only [hax, ↓reduceIte, hbx, Std.le_refl]
      · subst hax
        simpa only [↓reduceIte, hbx] using hyx.le.trans hab
      · subst hbx
        simpa only [hax, ↓reduceIte] using hmax a ha (lt_of_le_of_ne hab hax)
      · simpa only [hax, ↓reduceIte, hbx] using hab
    · intro a _
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact hyx.le
      · simp only [hax, ↓reduceIte, Std.le_refl]
  · refine ⟨fun a ↦ if a = x then y else a, ?_, ?_, ?_, Or.inr ?_⟩
    · intro a ha
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hxy.ne', hy⟩
      · simp only [hax, ↓reduceIte]
        exact Finset.mem_erase.2 ⟨hax, ha⟩
    · intro a ha
      simp only [(Finset.mem_erase.1 ha).1, ↓reduceIte]
    · intro a ha b hb hab
      by_cases hax : a = x <;> by_cases hbx : b = x
      · simp only [hax, ↓reduceIte, hbx, Std.le_refl]
      · subst hax
        simpa only [↓reduceIte, hbx] using hmin b hb (lt_of_le_of_ne hab (Ne.symm hbx))
      · subst hbx
        simpa only [hax, ↓reduceIte] using hab.trans hxy.le
      · simpa only [hax, ↓reduceIte, hbx] using hab
    · intro a _
      by_cases hax : a = x
      · simp only [hax, ↓reduceIte]
        exact hxy.le
      · simp only [hax, ↓reduceIte, Std.le_refl]

/-- Removing a beat point preserves the order fixed-point property. -/
theorem orderFixedPointProperty_erase_iff {s : Finset α} {x : α} (h : IsBeatPointIn s x) :
    OrderFixedPointProperty s ↔ OrderFixedPointProperty (s.erase x) := by
  obtain ⟨r, hmem, hfix, hmono, hcomp⟩ := exists_retract_of_isBeatPointIn h
  refine orderFixedPointProperty_iff_of_retract (Finset.erase_subset x s) r hmem hfix hmono ?_
  rcases hcomp with hc | hc
  · exact fun a ha ↦ Or.inl (hc a ha)
  · exact fun a ha ↦ Or.inr (hc a ha)

/-- `Dismantles s t`: the finset `t` is obtained from `s` by removing beat points one at a
time. -/
inductive Dismantles : Finset α → Finset α → Prop
  /-- Every finset dismantles onto itself. -/
  | refl (s : Finset α) : Dismantles s s
  /-- Remove a beat point of `s`, then continue. -/
  | erase {s t : Finset α} {x : α} : IsBeatPointIn s x → Dismantles (s.erase x) t →
      Dismantles s t

/-- A dismantling certificate: the list of beat points removed, in order. -/
def DismantlesAlong : Finset α → List α → Finset α → Prop
  | s, [], t => s = t
  | s, x :: l, t => IsBeatPointIn s x ∧ DismantlesAlong (s.erase x) l t

instance decidableDismantlesAlong [DecidableLE α] [DecidableLT α] :
    (s : Finset α) → (l : List α) → (t : Finset α) → Decidable (DismantlesAlong s l t)
  | s, [], t => inferInstanceAs (Decidable (s = t))
  | s, x :: l, t =>
    have := decidableDismantlesAlong (s.erase x) l t
    inferInstanceAs (Decidable (IsBeatPointIn s x ∧ DismantlesAlong (s.erase x) l t))

/-- A checked dismantling certificate gives a dismantling. -/
theorem DismantlesAlong.dismantles : {s t : Finset α} → {l : List α} →
    DismantlesAlong s l t → Dismantles s t
  | s, _, [], h => h ▸ Dismantles.refl s
  | _, _, _ :: _, h => Dismantles.erase h.1 (DismantlesAlong.dismantles h.2)

/-- Every dismantling is witnessed by a certificate. -/
theorem Dismantles.exists_dismantlesAlong {s t : Finset α} (h : Dismantles s t) :
    ∃ l, DismantlesAlong s l t := by
  induction h with
  | refl s => exact ⟨[], rfl⟩
  | erase hx _ ih =>
    obtain ⟨l, hl⟩ := ih
    exact ⟨_ :: l, hx, hl⟩

/-- Dismantling only removes points. -/
theorem Dismantles.subset {s t : Finset α} (h : Dismantles s t) : t ⊆ s := by
  induction h with
  | refl s => exact subset_rfl
  | erase _ _ ih => exact ih.trans (Finset.erase_subset _ _)

/-- Dismantlings compose. -/
theorem Dismantles.trans {s t u : Finset α} (h : Dismantles s t) (h' : Dismantles t u) :
    Dismantles s u := by
  induction h with
  | refl s => exact h'
  | erase hx _ ih => exact .erase hx (ih h')

/-- Dismantling preserves the order fixed-point property. -/
theorem Dismantles.orderFixedPointProperty_iff {s t : Finset α} (h : Dismantles s t) :
    OrderFixedPointProperty s ↔ OrderFixedPointProperty t := by
  induction h with
  | refl s => exact Iff.rfl
  | erase hx _ ih => exact (orderFixedPointProperty_erase_iff hx).trans ih

omit [DecidableEq α] in
/-- A one-point poset has the order fixed-point property. -/
theorem orderFixedPointProperty_singleton (e : α) :
    OrderFixedPointProperty ({e} : Finset α) :=
  fun f _ ↦ ⟨⟨e, Finset.mem_singleton_self e⟩,
    Subtype.ext (Finset.mem_singleton.1 (f _).property)⟩

omit [DecidableEq α] in
/-- The order fixed-point property of a finite poset is that of its universal finset. -/
theorem orderFixedPointProperty_univ_iff [Fintype α] :
    OrderFixedPointProperty (Finset.univ : Finset α) ↔ OrderFixedPointProperty α := by
  constructor
  · intro h f hf
    obtain ⟨p, hp⟩ := h (fun a ↦ ⟨f a, Finset.mem_univ _⟩) (fun a b hab ↦ hf _ _ hab)
    exact ⟨p, congrArg Subtype.val hp⟩
  · intro h f hf
    obtain ⟨p, hp⟩ := h (fun a ↦ f ⟨a, Finset.mem_univ _⟩) (fun a b hab ↦ hf _ _ hab)
    exact ⟨⟨p, Finset.mem_univ _⟩, Subtype.ext hp⟩

/-- A finite poset dismantling onto `t` has the order fixed-point property exactly when `t`
does. -/
theorem orderFixedPointProperty_iff_of_dismantles [Fintype α] {t : Finset α}
    (h : Dismantles Finset.univ t) :
    OrderFixedPointProperty α ↔ OrderFixedPointProperty t :=
  orderFixedPointProperty_univ_iff.symm.trans h.orderFixedPointProperty_iff

/-- A finite poset dismantling onto a point has the order fixed-point property. -/
theorem orderFixedPointProperty_of_dismantles [Fintype α] {e : α}
    (h : Dismantles Finset.univ {e}) : OrderFixedPointProperty α :=
  (orderFixedPointProperty_iff_of_dismantles h).2 (orderFixedPointProperty_singleton e)

end Order

section Topology

variable {α : Type*} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A subspace of a space with the topology of upper sets has the topology of upper sets of the
induced order. -/
instance isUpperSet_subtype (p : α → Prop) : Topology.IsUpperSet {a // p a} := by
  rw [Topology.isUpperSet_iff_nhds]
  intro a
  rw [nhds_subtype, Topology.IsUpperSet.nhds_eq_principal_Ici, Filter.comap_principal]
  rfl

/-- Two continuous maps into a space with the topology of upper sets, comparable at every point,
are homotopic relative to the set where they agree. -/
theorem homotopicRel_of_le {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Preorder Y]
    [Topology.IsUpperSet Y] {f g : C(X, Y)} (h : ∀ x, f x ≤ g x) :
    g.HomotopicRel f {x | f x = g x} := by
  classical
  let S : Set (unitInterval × X) := Prod.fst ⁻¹' ({1} : Set unitInterval)
  have hS : IsClosed S := isClosed_singleton.preimage continuous_fst
  have hcont : Continuous (S.piecewise (fun p ↦ f p.2) (fun p ↦ g p.2)) :=
    hS.continuous_piecewise_of_specializes (f.continuous.comp continuous_snd)
      (g.continuous.comp continuous_snd)
      (fun p ↦ Topology.IsUpperSet.specializes_iff_le.2 (h p.2))
  refine ⟨⟨⟨⟨_, hcont⟩, fun x ↦ ?_, fun x ↦ ?_⟩, fun t x hx ↦ ?_⟩⟩
  · simp only [Set.piecewise, Set.mem_preimage, Set.mem_singleton_iff, zero_ne_one, ↓reduceIte, S]
  · simp only [Set.piecewise, Set.mem_preimage, Set.mem_singleton_iff, ↓reduceIte, S]
  · change S.piecewise (fun p ↦ f p.2) (fun p ↦ g p.2) (t, x) = g x
    by_cases ht : (t, x) ∈ S
    · rw [Set.piecewise_eq_of_mem _ _ _ ht]
      exact hx
    · rw [Set.piecewise_eq_of_notMem _ _ _ ht]

/-- A homotopy relative to `S` can be restricted to a smaller set. -/
theorem _root_.ContinuousMap.HomotopicRel.mono' {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f g : C(X, Y)} {S T : Set X} (h : f.HomotopicRel g S) (hTS : T ⊆ S) :
    f.HomotopicRel g T :=
  h.map fun F ↦ ⟨F.toHomotopy, fun t x hx ↦ F.prop t x (hTS hx)⟩

/-- Precomposing a homotopy relative to `S` with a map gives a homotopy relative to the preimage
of `S`. -/
theorem _root_.ContinuousMap.HomotopicRel.precomp {X Y Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] {f g : C(Y, Z)} {S : Set Y}
    (h : f.HomotopicRel g S) (k : C(X, Y)) :
    (f.comp k).HomotopicRel (g.comp k) (k ⁻¹' S) :=
  h.map fun F ↦ ⟨F.toHomotopy.comp (ContinuousMap.Homotopy.refl k), fun t x hx ↦ F.prop t (k x) hx⟩

/-- The inclusion of finsets as a continuous map. -/
def finsetInclusion {s t : Finset α} (hts : t ⊆ s) : C(t, s) :=
  ⟨fun a ↦ ⟨a, hts a.property⟩, Topology.IsUpperSet.monotone_iff_continuous.1 fun _ _ h ↦ h⟩

/-- The inclusion of finsets does not move points. -/
@[simp] theorem finsetInclusion_apply {s t : Finset α} (hts : t ⊆ s) (a : t) :
    (finsetInclusion hts a : α) = a := rfl

variable [DecidableEq α]

/-- Dismantling `s` onto `t` gives a continuous retraction `r` of `s` onto `t` such that the
composite with the inclusion is homotopic to the identity relative to `t`. -/
theorem Dismantles.homotopicRel {s t : Finset α} (h : Dismantles s t) :
    ∃ r : C(s, t), (∀ a : t, r (finsetInclusion h.subset a) = a) ∧
      (ContinuousMap.id s).HomotopicRel ((finsetInclusion h.subset).comp r)
        {a | (a : α) ∈ t} := by
  induction h with
  | refl s =>
    refine ⟨ContinuousMap.id s, fun a ↦ rfl, ?_⟩
    exact HomotopicRel.refl _
  | @erase s t x hx ht ih =>
    obtain ⟨r', hr', hH'⟩ := ih
    obtain ⟨r, hmem, hfix, hmono, hcomp⟩ := exists_retract_of_isBeatPointIn hx
    let r1 : C(s, s.erase x) := ⟨fun a ↦ ⟨r a, hmem a a.property⟩,
      Topology.IsUpperSet.monotone_iff_continuous.1 fun a b hab ↦
        hmono _ a.property _ b.property hab⟩
    let i1 := finsetInclusion (Finset.erase_subset x s)
    have hsub : t ⊆ s.erase x := ht.subset
    have h1 : (ContinuousMap.id s).HomotopicRel (i1.comp r1) {a | (a : α) ∈ s.erase x} := by
      rcases hcomp with hc | hc
      · refine (homotopicRel_of_le (f := i1.comp r1) (g := ContinuousMap.id s)
          fun a ↦ hc a a.property).mono' fun a ha ↦ ?_
        exact Subtype.ext (hfix a ha)
      · refine (homotopicRel_of_le (f := ContinuousMap.id s) (g := i1.comp r1)
          fun a ↦ hc a a.property).symm.mono' fun a ha ↦ ?_
        exact Subtype.ext (hfix a ha).symm
    have h2 : (i1.comp r1).HomotopicRel (i1.comp (((finsetInclusion hsub).comp r').comp r1))
        (r1 ⁻¹' {a | (a : α) ∈ t}) := by
      simpa only [comp_assoc, Set.preimage_ofPred_eq,
          comp_id] using (hH'.comp_continuousMap i1).precomp r1
    refine ⟨r'.comp r1, fun a ↦ ?_, ?_⟩
    · have : r1 (finsetInclusion (hsub.trans (Finset.erase_subset x s)) a) =
          finsetInclusion hsub a := Subtype.ext (hfix a (hsub a.property))
      simp only [ContinuousMap.comp_apply, this, hr']
    · refine (h1.mono' fun a ha ↦ hsub ha).trans (h2.mono' fun a (ha : (a : α) ∈ t) ↦ ?_)
      change r a ∈ t
      rwa [hfix a (hsub ha)]

/-- Dismantling `s` onto `t` makes `s` and `t` homotopy equivalent. -/
noncomputable def Dismantles.homotopyEquiv {s t : Finset α} (h : Dismantles s t) : s ≃ₕ t where
  toFun := h.homotopicRel.choose
  invFun := finsetInclusion h.subset
  left_inv := h.homotopicRel.choose_spec.2.homotopic.symm
  right_inv := by
    have : (h.homotopicRel.choose).comp (finsetInclusion h.subset) = ContinuousMap.id t :=
      ContinuousMap.ext h.homotopicRel.choose_spec.1
    rw [this]

/-- A finite subposet dismantling onto a point is contractible. -/
theorem Dismantles.contractibleSpace {s : Finset α} {e : α} (h : Dismantles s {e}) :
    ContractibleSpace s := by
  have : Nonempty ({e} : Finset α) := ⟨⟨e, Finset.mem_singleton_self e⟩⟩
  have : Subsingleton ({e} : Finset α) := ⟨fun a b ↦ Subtype.ext
    ((Finset.mem_singleton.1 a.property).trans (Finset.mem_singleton.1 b.property).symm)⟩
  exact h.homotopyEquiv.contractibleSpace

/-- A finite subposet dismantling onto a point `e` deforms onto `e` relative to `e`. -/
theorem Dismantles.homotopicRel_const {s : Finset α} {e : α} (h : Dismantles s {e}) :
    ∃ he : e ∈ s, (ContinuousMap.id s).HomotopicRel (ContinuousMap.const s ⟨e, he⟩)
      {⟨e, he⟩} := by
  have he : e ∈ s := h.subset (Finset.mem_singleton_self e)
  obtain ⟨r, -, hH⟩ := h.homotopicRel
  refine ⟨he, ?_⟩
  have hc : (finsetInclusion h.subset).comp r = ContinuousMap.const s ⟨e, he⟩ :=
    ContinuousMap.ext fun a ↦ Subtype.ext (Finset.mem_singleton.1 (r a).property)
  rw [hc] at hH
  exact hH.mono' fun a ha ↦ by
    rw [Set.mem_singleton_iff] at ha
    subst ha
    exact Finset.mem_singleton_self e

/-- A space with a point `e` and a deformation of the identity onto `e` relative to `e` has an
H-space structure, with constant multiplication. -/
theorem admitsHSpaceStructure_of_homotopicRel_const {X : Type*} [TopologicalSpace X] (e : X)
    (h : (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X e) {e}) :
    AdmitsHSpaceStructure X := by
  obtain ⟨K⟩ := h.symm
  exact ⟨⟨{
    hmul := ContinuousMap.const (X × X) e
    e := e
    hmul_e_e := rfl
    eHmul := K.cast (by ext; rfl) rfl
    hmulE := K.cast (by ext; rfl) rfl }⟩⟩

/-- A finite subposet dismantling onto a point admits an H-space structure. -/
theorem Dismantles.admitsHSpaceStructure {s : Finset α} {e : α} (h : Dismantles s {e}) :
    AdmitsHSpaceStructure s := by
  obtain ⟨he, hH⟩ := h.homotopicRel_const
  exact admitsHSpaceStructure_of_homotopicRel_const _ hH

/-- The universal finset of a finite space is homeomorphic to the space. -/
def univHomeomorph [Fintype α] : (Finset.univ : Finset α) ≃ₜ α where
  toFun a := a
  invFun a := ⟨a, Finset.mem_univ a⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal
  continuous_invFun := continuous_id.subtype_mk _

/-- A finite space with the topology of upper sets dismantling onto `t` is homotopy equivalent
to `t`. -/
noncomputable def homotopyEquivOfDismantles [Fintype α] {t : Finset α}
    (h : Dismantles Finset.univ t) : α ≃ₕ t :=
  univHomeomorph.symm.toHomotopyEquiv.trans h.homotopyEquiv

/-- A finite space with the topology of upper sets dismantling onto a point is contractible. -/
theorem contractibleSpace_of_dismantles [Fintype α] {e : α} (h : Dismantles Finset.univ {e}) :
    ContractibleSpace α :=
  have := h.contractibleSpace
  univHomeomorph.symm.contractibleSpace

/-- A finite space with the topology of upper sets dismantling onto a point admits an H-space
structure. -/
theorem admitsHSpaceStructure_of_dismantles [Fintype α] {e : α}
    (h : Dismantles Finset.univ {e}) : AdmitsHSpaceStructure α := by
  have := h.admitsHSpaceStructure
  exact admitsHSpaceStructure_of_homeomorph univHomeomorph

/-- The fixed-point property of a finite space with the topology of upper sets is that of any
finset it dismantles onto. -/
theorem fixedPointProperty_iff_of_dismantles [Fintype α] {t : Finset α}
    (h : Dismantles Finset.univ t) :
    FixedPointProperty α ↔ OrderFixedPointProperty t :=
  fixedPointProperty_iff.trans (orderFixedPointProperty_iff_of_dismantles h)

/-- A finite space with the topology of upper sets dismantling onto a point has the fixed-point
property. -/
theorem fixedPointProperty_of_dismantles [Fintype α] {e : α}
    (h : Dismantles Finset.univ {e}) : FixedPointProperty α :=
  fixedPointProperty_iff.2 (orderFixedPointProperty_of_dismantles h)

end Topology

end TopologyByExample.FinitePoset

end

end _Consolidated_003

-- Source: TopologyByExample.Slices.FiniteT0.ConstructionsSemiregular
section _Consolidated_004

/-!
# Making a finite poset semiregular by adjoining maximal points

Given a partial order `P` and a set `S` of its points, `Decoration P S` adjoins, for each `x ∈ S`,
a new maximal point `top x` whose strict lower set is the set of points below `x`. Each new point
is a down beat point, with `x` the greatest point strictly below it.

When `S` is the set of non-maximal points of `P`, the result `Semiregularization P` is
semiregular in the topology of upper sets: if `x ≤ y` fails, then either `y` is a new point or a
maximal point of `P`, and the only maximal points above `y` are then incompatible with `x`, or `y`
is non-maximal and the new point `top y` is a maximal point above `y` lying above `x` only when
`x ≤ y`.

The minimal points of the decoration are those of `P`, and those below `top x` are those below
`x`, so covering dimension at most one is unchanged. Every order automorphism of `P` that
preserves `S` extends to the decoration; for the non-maximal points this is every automorphism,
so a noncommutative automorphism group stays noncommutative.

## Main results

* `TopologyByExample.FinitePoset.Decoration.isDownBeatPoint_top`: each new point is a down beat
  point.
* `TopologyByExample.FinitePoset.Decoration.semiregularSpace`: adjoining a new point above each
  non-maximal point gives a semiregular space.
* `TopologyByExample.FinitePoset.Decoration.dimAtMostOneSpace_iff`: the decoration has covering
  dimension at most one exactly when `P` does.
* `TopologyByExample.FinitePoset.Decoration.extend`: the extension of an order automorphism
  preserving `S`.
* `TopologyByExample.FinitePoset.Decoration.not_abelianHomeomorphismGroup`: a noncommutative
  homeomorphism group stays noncommutative in the semiregularization.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-- The partial order `P` together with a new point `top x` for each `x ∈ S`, lying above exactly
the points below `x`. -/
inductive Decoration (P : Type*) (S : Set P) where
  /-- A point of `P`. -/
  | of (p : P) : Decoration P S
  /-- The new point attached to `x ∈ S`. -/
  | top (x : S) : Decoration P S

namespace Decoration

variable {P : Type*} {S : Set P}

/-- The decoration as a sum. -/
def equivSum : Decoration P S ≃ P ⊕ S where
  toFun
    | of p => .inl p
    | top x => .inr x
  invFun
    | .inl p => of p
    | .inr x => top x
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

instance [Finite P] : Finite (Decoration P S) := Finite.of_equiv _ equivSum.symm

/-- The order of the decoration. -/
protected def Le [LE P] : Decoration P S → Decoration P S → Prop
  | of p, of q => p ≤ q
  | of p, top x => p ≤ x
  | top _, of _ => False
  | top x, top y => x = y

instance [PartialOrder P] : PartialOrder (Decoration P S) where
  le := Decoration.Le
  le_refl x := by
    cases x
    · exact le_refl (α := P) _
    · exact rfl
  le_trans x y z hxy hyz := by
    cases x <;> cases y <;> cases z
    · exact le_trans (α := P) hxy hyz
    · exact le_trans (α := P) hxy hyz
    · exact hyz.elim
    · exact (show _ = _ from hyz) ▸ hxy
    · exact hxy.elim
    · exact hxy.elim
    · exact hyz.elim
    · exact Eq.trans hxy hyz
  le_antisymm x y hxy hyx := by
    cases x <;> cases y
    · exact congrArg of (le_antisymm (α := P) hxy hyx)
    · exact hyx.elim
    · exact hxy.elim
    · exact congrArg top hxy

theorem of_injective : Function.Injective (of : P → Decoration P S) := fun _ _ h ↦ of.inj h

/-- An order automorphism of `P` mapping `S` onto itself, extended to the decoration. -/
def extend (σ : Equiv.Perm P) (hσ : ∀ x, σ x ∈ S ↔ x ∈ S) : Equiv.Perm (Decoration P S) where
  toFun
    | of p => of (σ p)
    | top x => top ⟨σ x, (hσ x).2 x.property⟩
  invFun
    | of p => of (σ.symm p)
    | top x => top ⟨σ.symm x, (hσ _).1 (by rw [Equiv.apply_symm_apply]; exact x.property)⟩
  left_inv x := by cases x <;> simp
  right_inv x := by cases x <;> simp

@[simp] theorem extend_of (σ : Equiv.Perm P) (hσ : ∀ x, σ x ∈ S ↔ x ∈ S) (p : P) :
    extend σ hσ (of p) = of (σ p) := rfl

@[simp] theorem extend_top (σ : Equiv.Perm P) (hσ : ∀ x, σ x ∈ S ↔ x ∈ S) (x : S) :
    extend σ hσ (top x) = top ⟨σ x, (hσ x).2 x.property⟩ := rfl

variable [PartialOrder P]

@[simp] theorem of_le_of {p q : P} : (of p : Decoration P S) ≤ of q ↔ p ≤ q := Iff.rfl

@[simp] theorem of_le_top {p : P} {x : S} : (of p : Decoration P S) ≤ top x ↔ p ≤ x := Iff.rfl

@[simp] theorem not_top_le_of (x : S) (p : P) : ¬ (top x : Decoration P S) ≤ of p := id

@[simp] theorem top_le_top {x y : S} : (top x : Decoration P S) ≤ top y ↔ x = y := Iff.rfl

/-- The new points are maximal. -/
theorem isMax_top (x : S) : IsMax (top x : Decoration P S) := by
  intro y hy
  cases y with
  | of p => exact absurd hy (not_top_le_of x p)
  | top y => exact le_of_eq (congrArg top (top_le_top.1 hy)).symm

/-- Each new point `top x` is a down beat point: `x` is the greatest point strictly below it. -/
theorem isDownBeatPoint_top (x : S) : IsDownBeatPoint (top x : Decoration P S) := by
  refine ⟨of x, lt_of_le_not_ge (of_le_top.2 le_rfl) (not_top_le_of _ _), fun z hz ↦ ?_⟩
  cases z with
  | of p => exact of_le_of.2 (of_le_top.1 hz.le)
  | top y => exact absurd (top_le_top.2 (top_le_top.1 hz.le).symm) hz.not_ge

@[simp] theorem isMin_of {p : P} : IsMin (of p : Decoration P S) ↔ IsMin p := by
  refine ⟨fun h q hq ↦ of_le_of.1 (h (of_le_of.2 hq)), fun h y hy ↦ ?_⟩
  cases y with
  | of q => exact of_le_of.2 (h (of_le_of.1 hy))
  | top y => exact absurd hy (not_top_le_of y p)

theorem not_isMin_top (x : S) : ¬ IsMin (top x : Decoration P S) :=
  fun h ↦ not_top_le_of x x (h (of_le_top.2 le_rfl))

/-- The minimal points below a point of `P`. -/
theorem minimalBelow_of (p : P) : minimalBelow (of p : Decoration P S) = of '' minimalBelow p := by
  ext y
  cases y with
  | of q => simp only [minimalBelow, mem_ofPred_eq, isMin_of, of_le_of, mem_image,
      of_injective.eq_iff, exists_eq_right]
  | top y => simp only [minimalBelow, mem_ofPred_eq, not_isMin_top, not_top_le_of, and_self,
      mem_image, reduceCtorEq, and_false, exists_false]

/-- The minimal points below a new point are those below the point it is attached to. -/
theorem minimalBelow_top (x : S) :
    minimalBelow (top x : Decoration P S) = of '' minimalBelow (x : P) := by
  ext y
  cases y with
  | of q => simp only [minimalBelow, mem_ofPred_eq, isMin_of, of_le_top, mem_image,
      of_injective.eq_iff, exists_eq_right]
  | top y => simp only [minimalBelow, mem_ofPred_eq, not_isMin_top, top_le_top, false_and,
      mem_image, reduceCtorEq, and_false, exists_false]

/-- Adjoining a new point above every non-maximal point and above no maximal point satisfies the
order test for semiregularity. -/
theorem common_upper_bounds (hS : ∀ x, x ∈ S ↔ ¬ IsMax x) (x y : Decoration P S)
    (h : ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) : x ≤ y := by
  cases y with
  | top t =>
    obtain ⟨w, hxw, htw⟩ := h (top t) le_rfl
    cases w with
    | of q => exact absurd htw (not_top_le_of t q)
    | top s => rwa [← top_le_top.1 htw] at hxw
  | of p =>
    by_cases hp : IsMax p
    · obtain ⟨w, hxw, hpw⟩ := h (of p) le_rfl
      cases w with
      | of q =>
        rwa [← hp.eq_of_le (of_le_of.1 hpw)] at hxw
      | top s => exact absurd (hp.mono (of_le_top.1 hpw)) ((hS s).1 s.property)
    · let t : S := ⟨p, (hS p).2 hp⟩
      obtain ⟨w, hxw, htw⟩ := h (top t) (of_le_top.2 le_rfl)
      cases w with
      | of q => exact absurd htw (not_top_le_of t q)
      | top s =>
        rw [← top_le_top.1 htw] at hxw
        cases x with
        | of q => exact of_le_of.2 (of_le_top.1 hxw)
        | top r =>
          exfalso
          obtain ⟨q, hpq⟩ := not_isMax_iff.1 hp
          obtain ⟨w, hxw', hqw⟩ := h (of q) (of_le_of.2 hpq.le)
          rw [top_le_top.1 hxw] at hxw'
          cases w with
          | of u => exact not_top_le_of t u hxw'
          | top u =>
            rw [← top_le_top.1 hxw'] at hqw
            exact hpq.not_ge (of_le_top.1 hqw)

/-- The extension of an order automorphism is an order automorphism. -/
theorem preservesOrder_extend {σ : Equiv.Perm P} (hσ : ∀ x, σ x ∈ S ↔ x ∈ S)
    (h : PreservesOrder σ) : PreservesOrder (extend σ hσ) := by
  intro a b
  cases a <;> cases b
  · exact h _ _
  · exact h _ _
  · exact Iff.rfl
  · simp only [extend_top, top_le_top, Subtype.ext_iff, σ.injective.eq_iff]

/-- An order automorphism maps the non-maximal points onto themselves. -/
theorem isMax_apply_iff_of_preservesOrder {σ : Equiv.Perm P} (h : PreservesOrder σ) (x : P) :
    IsMax (σ x) ↔ IsMax x := by
  constructor
  · intro hx y hy
    exact (h _ _).1 (hx ((h _ _).2 hy))
  · intro hx y hy
    have hy' : σ x ≤ σ (σ.symm y) := by rwa [Equiv.apply_symm_apply]
    have := (h _ _).2 (hx ((h _ _).1 hy'))
    rwa [Equiv.apply_symm_apply] at this

/-- Noncommuting order automorphisms of `P` give noncommuting order automorphisms of the
decoration attached to the non-maximal points. -/
theorem not_orderAutomorphismsCommute (hS : ∀ x, x ∈ S ↔ ¬ IsMax x)
    (h : ¬ OrderAutomorphismsCommute P) : ¬ OrderAutomorphismsCommute (Decoration P S) := by
  intro hc
  apply h
  intro e f he hf a
  have hS' {σ : Equiv.Perm P} (hσ : PreservesOrder σ) (x : P) : σ x ∈ S ↔ x ∈ S := by
    rw [hS, hS, isMax_apply_iff_of_preservesOrder hσ]
  have := hc (extend e (hS' he)) (extend f (hS' hf)) (preservesOrder_extend _ he)
    (preservesOrder_extend _ hf) (of a)
  simpa only [extend_of, of_injective.eq_iff] using this

/-- The decoration carries the topology of upper sets. -/
instance : TopologicalSpace (Decoration P S) := Topology.upperSet _

instance : Topology.IsUpperSet (Decoration P S) := ⟨rfl⟩

variable [TopologicalSpace (Decoration P S)] [Topology.IsUpperSet (Decoration P S)]

/-- Adjoining a new maximal point above each non-maximal point of a poset, lying above exactly the
points below it, gives a semiregular space. -/
theorem semiregularSpace (hS : ∀ x, x ∈ S ↔ ¬ IsMax x) : SemiregularSpace (Decoration P S) :=
  FiniteT0.semiregularSpace_iff_common_upper_bounds.2 (common_upper_bounds hS)

/-- The decoration has covering dimension at most one exactly when `P` does. -/
theorem dimAtMostOneSpace_iff [Finite P] [TopologicalSpace P] [Topology.IsUpperSet P] :
    DimAtMostOneSpace (Decoration P S) ↔ DimAtMostOneSpace P := by
  rw [FinitePoset.dimAtMostOneSpace_iff, FinitePoset.dimAtMostOneSpace_iff]
  constructor
  · intro h p
    have := h (of p)
    rwa [minimalBelow_of, ncard_image_of_injective _ of_injective] at this
  · intro h y
    cases y with
    | of p => rw [minimalBelow_of, ncard_image_of_injective _ of_injective]; exact h p
    | top x => rw [minimalBelow_top, ncard_image_of_injective _ of_injective]; exact h x

/-- A noncommutative homeomorphism group of a poset stays noncommutative after adjoining a new
point above each non-maximal point. -/
theorem not_abelianHomeomorphismGroup [TopologicalSpace P] [Topology.IsUpperSet P]
    (hS : ∀ x, x ∈ S ↔ ¬ IsMax x) (h : ¬ AbelianHomeomorphismGroup P) :
    ¬ AbelianHomeomorphismGroup (Decoration P S) := by
  rw [abelianHomeomorphismGroup_iff] at h ⊢
  exact not_orderAutomorphismsCommute hS h

end Decoration

/-- The semiregularization of `P`: a new maximal point above each non-maximal point. -/
abbrev Semiregularization (P : Type*) [PartialOrder P] : Type _ :=
  Decoration P {x | ¬ IsMax x}

namespace Semiregularization

variable {P : Type*} [PartialOrder P]

/-- The semiregularization of a poset is semiregular. -/
theorem semiregularSpace [TopologicalSpace (Semiregularization P)]
    [Topology.IsUpperSet (Semiregularization P)] : SemiregularSpace (Semiregularization P) :=
  Decoration.semiregularSpace fun _ ↦ Iff.rfl

/-- The semiregularization of a poset with a noncommutative homeomorphism group has a
noncommutative homeomorphism group. -/
theorem not_abelianHomeomorphismGroup [TopologicalSpace P] [Topology.IsUpperSet P]
    [TopologicalSpace (Semiregularization P)] [Topology.IsUpperSet (Semiregularization P)]
    (h : ¬ AbelianHomeomorphismGroup P) : ¬ AbelianHomeomorphismGroup (Semiregularization P) :=
  Decoration.not_abelianHomeomorphismGroup (fun _ ↦ Iff.rfl) h

end Semiregularization

example : SemiregularSpace (Semiregularization (Fin 3)) := Semiregularization.semiregularSpace

end TopologyByExample.FinitePoset

end

end _Consolidated_004

-- Source: TopologyByExample.Slices.FiniteT0.ConstructionsSum
section _Consolidated_005

/-!
# Disjoint unions of finite posets

The topological sum of two spaces carrying the topology of upper sets carries the topology of
upper sets for the disjoint sum of the two orders. The order-theoretic tests for normality,
complete normality, semiregularity, extremal disconnectedness and covering dimension at most one
only ever compare points lying in a common summand, so each of these properties holds for the
sum exactly when it holds for both summands.

A sum of two nonempty spaces is disconnected, and exchanging the summands by constant maps gives a
continuous self-map without fixed points. An order automorphism of a sum of connected posets maps
each summand onto a summand. Hence a sum of two connected, rigid, non-isomorphic posets is rigid,
and the only automorphisms of the sum of two copies of a connected rigid poset are the identity
and the exchange of the two copies.

## Main results

* `TopologyByExample.FinitePoset.instIsUpperSetSum`: the sum topology of two upper set topologies
  is the upper set topology of the sum order.
* `TopologyByExample.FinitePoset.normalSpace_sum_iff`, `completelyNormalSpace_sum_iff`,
  `semiregularSpace_sum_iff`, `extremallyDisconnected_sum_iff`, `dimAtMostOneSpace_sum_iff`.
* `TopologyByExample.FinitePoset.not_preconnectedSpace_sum`,
  `TopologyByExample.FinitePoset.not_fixedPointProperty_sum`.
* `TopologyByExample.FinitePoset.rigidSpace_sum`: a sum of two connected, rigid, non-homeomorphic
  upper set spaces is rigid.
* `TopologyByExample.FinitePoset.abelianHomeomorphismGroup_sum_self`,
  `TopologyByExample.FinitePoset.not_homeomorphismFixedPointProperty_sum_self`,
  `TopologyByExample.FinitePoset.not_rigidSpace_sum_self`: two copies of a connected rigid space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology Sum

variable {α β : Type*}

/-- The exchange of the two copies in a sum of two copies of a poset. -/
def sumSwap (α : Type*) : Equiv.Perm (α ⊕ α) := Equiv.sumComm α α

@[simp] theorem sumSwap_apply (x : α ⊕ α) : sumSwap α x = x.swap := rfl

/-- The exchange of the two copies has no fixed point. -/
theorem sumSwap_apply_ne (x : α ⊕ α) : sumSwap α x ≠ x := by
  rcases x with a | a <;> simp

section Order

variable [PartialOrder α] [PartialOrder β]

/-- A set in a disjoint sum is an upper set exactly when both of its traces are. -/
theorem isUpperSet_sum_iff {s : Set (α ⊕ β)} :
    IsUpperSet s ↔ IsUpperSet (inl ⁻¹' s) ∧ IsUpperSet (inr ⁻¹' s) := by
  refine ⟨fun h ↦ ⟨h.preimage inl_mono, h.preimage inr_mono⟩, fun ⟨hl, hr⟩ x y hxy hx ↦ ?_⟩
  rcases x with a | a <;> rcases y with b | b
  · exact hl (inl_le_inl_iff.1 hxy) hx
  · exact absurd hxy not_inl_le_inr
  · exact absurd hxy not_inr_le_inl
  · exact hr (inr_le_inr_iff.1 hxy) hx

@[simp] theorem isMin_inl_iff {a : α} : IsMin (inl a : α ⊕ β) ↔ IsMin a := by
  refine ⟨fun h b hb ↦ inl_le_inl_iff.1 (h (inl_le_inl_iff.2 hb)), fun h y hy ↦ ?_⟩
  rcases y with b | b
  · exact inl_le_inl_iff.2 (h (inl_le_inl_iff.1 hy))
  · exact absurd hy not_inr_le_inl

@[simp] theorem isMin_inr_iff {b : β} : IsMin (inr b : α ⊕ β) ↔ IsMin b := by
  refine ⟨fun h a ha ↦ inr_le_inr_iff.1 (h (inr_le_inr_iff.2 ha)), fun h y hy ↦ ?_⟩
  rcases y with a | a
  · exact absurd hy not_inl_le_inr
  · exact inr_le_inr_iff.2 (h (inr_le_inr_iff.1 hy))

@[simp] theorem isMax_inl_iff {a : α} : IsMax (inl a : α ⊕ β) ↔ IsMax a := by
  refine ⟨fun h b hb ↦ inl_le_inl_iff.1 (h (inl_le_inl_iff.2 hb)), fun h y hy ↦ ?_⟩
  rcases y with b | b
  · exact inl_le_inl_iff.2 (h (inl_le_inl_iff.1 hy))
  · exact absurd hy not_inl_le_inr

@[simp] theorem isMax_inr_iff {b : β} : IsMax (inr b : α ⊕ β) ↔ IsMax b := by
  refine ⟨fun h a ha ↦ inr_le_inr_iff.1 (h (inr_le_inr_iff.2 ha)), fun h y hy ↦ ?_⟩
  rcases y with a | a
  · exact absurd hy not_inr_le_inl
  · exact inr_le_inr_iff.2 (h (inr_le_inr_iff.1 hy))

/-- The minimal points below a point of the left summand. -/
theorem minimalBelow_inl (a : α) :
    minimalBelow (inl a : α ⊕ β) = inl '' minimalBelow a := by
  ext x
  rcases x with b | b
  · simp only [minimalBelow, mem_ofPred_eq, isMin_inl_iff, inl_le_inl_iff, mem_image, inl.injEq,
      exists_eq_right]
  · simp only [minimalBelow, mem_ofPred_eq, isMin_inr_iff, not_inr_le_inl, and_false, mem_image,
      reduceCtorEq, exists_false]

/-- The minimal points below a point of the right summand. -/
theorem minimalBelow_inr (b : β) :
    minimalBelow (inr b : α ⊕ β) = inr '' minimalBelow b := by
  ext x
  rcases x with a | a
  · simp only [minimalBelow, mem_ofPred_eq, isMin_inl_iff, not_inl_le_inr, and_false, mem_image,
      reduceCtorEq, exists_false]
  · simp only [minimalBelow, mem_ofPred_eq, isMin_inr_iff, inr_le_inr_iff, mem_image, inr.injEq,
      exists_eq_right]

/-- Comparable points of a sum lie in the same summand. -/
theorem isLeft_eq_of_le {x y : α ⊕ β} (h : x ≤ y) : x.isLeft = y.isLeft := by
  rcases x with a | a <;> rcases y with b | b
  · rfl
  · exact absurd h not_inl_le_inr
  · exact absurd h not_inr_le_inl
  · rfl

/-- A monotone map from a poset in which any two points are joined by a zigzag of comparable
points to a disjoint sum takes all its values in one summand. -/
theorem forall_eq_inl_or_forall_eq_inr {γ : Type*} [Preorder γ] {f : γ → α ⊕ β}
    (hf : Monotone f) (hγ : ∀ x y : γ, Relation.EqvGen (· ≤ ·) x y) :
    (∀ x, ∃ a, f x = inl a) ∨ (∀ x, ∃ b, f x = inr b) := by
  by_cases hne : Nonempty γ
  · obtain ⟨x₀⟩ := hne
    have hside (x : γ) : (f x).isLeft = (f x₀).isLeft := by
      induction hγ x x₀ with
      | rel a b hab => exact isLeft_eq_of_le (hf hab)
      | refl => rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
    cases h₀ : (f x₀).isLeft
    · refine Or.inr fun x ↦ isRight_iff.1 ?_
      rw [← not_isLeft, hside, h₀]
      decide
    · exact Or.inl fun x ↦ isLeft_iff.1 ((hside x).trans h₀)
  · exact Or.inl fun x ↦ absurd ⟨x⟩ hne

/-- The composite of two order automorphisms is an order automorphism. -/
theorem PreservesOrder.mul {γ : Type*} [Preorder γ] {e f : Equiv.Perm γ} (he : PreservesOrder e)
    (hf : PreservesOrder f) : PreservesOrder (e * f) := fun a b ↦ by
  rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, he, hf]

/-- An order automorphism of a sum that maps the left summand onto itself is the identity there,
when the left summand is rigid. -/
theorem eq_inl_of_orderRigid {e : Equiv.Perm (α ⊕ β)} (he : PreservesOrder e)
    (hα : OrderRigid α) (h : ∀ a, ∃ a', e (inl a) = inl a')
    (h' : ∀ a, ∃ a', e.symm (inl a) = inl a') (a : α) : e (inl a) = inl a := by
  choose φ hφ using h
  choose ψ hψ using h'
  have hψφ (a : α) : ψ (φ a) = a :=
    inl_injective (by rw [← hψ, ← hφ, Equiv.symm_apply_apply])
  have hφψ (a : α) : φ (ψ a) = a :=
    inl_injective (by rw [← hφ, ← hψ, Equiv.apply_symm_apply])
  let p : Equiv.Perm α := ⟨φ, ψ, hψφ, hφψ⟩
  have hp : PreservesOrder p := fun x y ↦ by
    change φ x ≤ φ y ↔ x ≤ y
    rw [← inl_le_inl_iff (β := β), ← hφ, ← hφ, he, inl_le_inl_iff]
  rw [hφ]
  exact congrArg inl (hα p hp a)

/-- An order automorphism of a sum that maps the right summand onto itself is the identity there,
when the right summand is rigid. -/
theorem eq_inr_of_orderRigid {e : Equiv.Perm (α ⊕ β)} (he : PreservesOrder e)
    (hβ : OrderRigid β) (h : ∀ b, ∃ b', e (inr b) = inr b')
    (h' : ∀ b, ∃ b', e.symm (inr b) = inr b') (b : β) : e (inr b) = inr b := by
  choose φ hφ using h
  choose ψ hψ using h'
  have hψφ (b : β) : ψ (φ b) = b :=
    inr_injective (by rw [← hψ, ← hφ, Equiv.symm_apply_apply])
  have hφψ (b : β) : φ (ψ b) = b :=
    inr_injective (by rw [← hφ, ← hψ, Equiv.apply_symm_apply])
  let p : Equiv.Perm β := ⟨φ, ψ, hψφ, hφψ⟩
  have hp : PreservesOrder p := fun x y ↦ by
    change φ x ≤ φ y ↔ x ≤ y
    rw [← inr_le_inr_iff (α := α), ← hφ, ← hφ, he, inr_le_inr_iff]
  rw [hφ]
  exact congrArg inr (hβ p hp b)

/-- An order automorphism of a sum of two posets that are connected by zigzags and not
order-isomorphic maps the left summand into itself. -/
theorem exists_eq_inl_of_isEmpty_orderIso (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (hβ : ∀ x y : β, Relation.EqvGen (· ≤ ·) x y) (hiso : IsEmpty (α ≃o β))
    {e : Equiv.Perm (α ⊕ β)} (he : PreservesOrder e) (a : α) : ∃ a', e (inl a) = inl a' := by
  have hmono : Monotone (e ∘ inl : α → α ⊕ β) := fun x y hxy ↦ (he _ _).2 (inl_le_inl_iff.2 hxy)
  have hmono' : Monotone (e.symm ∘ inr : β → α ⊕ β) := fun x y hxy ↦
    (he.symm _ _).2 (inr_le_inr_iff.2 hxy)
  rcases forall_eq_inl_or_forall_eq_inr hmono hα with h | h
  · exact h a
  exfalso
  obtain ⟨b, hb⟩ := h a
  rcases forall_eq_inl_or_forall_eq_inr hmono' hβ with h' | h'
  · choose φ hφ using h
    choose ψ hψ using h'
    have hψφ (a : α) : ψ (φ a) = a := inl_injective (by
      rw [← hψ, Function.comp_apply, ← hφ, Function.comp_apply, Equiv.symm_apply_apply])
    have hφψ (b : β) : φ (ψ b) = b := inr_injective (by
      rw [← hφ, Function.comp_apply, ← hψ, Function.comp_apply, Equiv.apply_symm_apply])
    refine hiso.false ⟨⟨φ, ψ, hψφ, hφψ⟩, fun {x y} ↦ ?_⟩
    change φ x ≤ φ y ↔ x ≤ y
    rw [← inr_le_inr_iff (α := α), ← hφ, ← hφ, Function.comp_apply, Function.comp_apply, he,
      inl_le_inl_iff]
  · obtain ⟨b', hb'⟩ := h' b
    have hba : e.symm (inr b) = inl a := by
      rw [← hb, Function.comp_apply, Equiv.symm_apply_apply]
    rw [Function.comp_apply, hba] at hb'
    exact inl_ne_inr hb'

/-- A sum of two rigid posets that are connected by zigzags and not order-isomorphic is
rigid. -/
theorem orderRigid_sum (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (hβ : ∀ x y : β, Relation.EqvGen (· ≤ ·) x y) (hiso : IsEmpty (α ≃o β))
    (rα : OrderRigid α) (rβ : OrderRigid β) : OrderRigid (α ⊕ β) := by
  intro e he x
  have hl := exists_eq_inl_of_isEmpty_orderIso hα hβ hiso he
  have hl' := exists_eq_inl_of_isEmpty_orderIso hα hβ hiso he.symm
  have hr (b : β) : ∃ b', e (inr b) = inr b' := by
    rcases hb : e (inr b) with a | b'
    · obtain ⟨a', ha'⟩ := hl' a
      rw [← hb, Equiv.symm_apply_apply] at ha'
      exact absurd ha' inr_ne_inl
    · exact ⟨b', rfl⟩
  have hr' (b : β) : ∃ b', e.symm (inr b) = inr b' := by
    rcases hb : e.symm (inr b) with a | b'
    · obtain ⟨a', ha'⟩ := hl a
      rw [← hb, Equiv.apply_symm_apply] at ha'
      exact absurd ha' inr_ne_inl
    · exact ⟨b', rfl⟩
  rcases x with a | b
  · exact eq_inl_of_orderRigid he rα hl hl' a
  · exact eq_inr_of_orderRigid he rβ hr hr' b

/-- The exchange of the two copies is an order automorphism. -/
theorem preservesOrder_sumSwap : PreservesOrder (sumSwap α) := fun _ _ ↦ swap_le_swap_iff

/-- An order automorphism of two copies of a rigid poset connected by zigzags that maps the first
copy into itself is the identity. -/
theorem eq_self_of_sum_self (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y) (rα : OrderRigid α)
    {e : Equiv.Perm (α ⊕ α)} (he : PreservesOrder e) (hl : ∀ a, ∃ a', e (inl a) = inl a')
    (x : α ⊕ α) : e x = x := by
  have hr (a : α) : ∃ a', e (inr a) = inr a' := by
    have hmono : Monotone (e ∘ inr : α → α ⊕ α) := fun x y hxy ↦
      (he _ _).2 (inr_le_inr_iff.2 hxy)
    rcases forall_eq_inl_or_forall_eq_inr hmono hα with h | h
    · exfalso
      rcases hy : e.symm (inr a) with c | c
      · obtain ⟨c', hc'⟩ := hl c
        rw [← hy, Equiv.apply_symm_apply] at hc'
        exact inr_ne_inl hc'
      · obtain ⟨c', hc'⟩ := h c
        rw [Function.comp_apply, ← hy, Equiv.apply_symm_apply] at hc'
        exact inr_ne_inl hc'
    · exact h a
  have hl' (a : α) : ∃ a', e.symm (inl a) = inl a' := by
    rcases hy : e.symm (inl a) with c | c
    · exact ⟨c, rfl⟩
    · obtain ⟨c', hc'⟩ := hr c
      rw [← hy, Equiv.apply_symm_apply] at hc'
      exact absurd hc' inl_ne_inr
  have hr' (a : α) : ∃ a', e.symm (inr a) = inr a' := by
    rcases hy : e.symm (inr a) with c | c
    · obtain ⟨c', hc'⟩ := hl c
      rw [← hy, Equiv.apply_symm_apply] at hc'
      exact absurd hc' inr_ne_inl
    · exact ⟨c, rfl⟩
  rcases x with a | a
  · exact eq_inl_of_orderRigid he rα hl hl' a
  · exact eq_inr_of_orderRigid he rα hr hr' a

/-- The only order automorphisms of two copies of a rigid poset connected by zigzags are the
identity and the exchange of the two copies. -/
theorem eq_self_or_eq_swap_of_sum_self (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (rα : OrderRigid α) {e : Equiv.Perm (α ⊕ α)} (he : PreservesOrder e) :
    (∀ x, e x = x) ∨ ∀ x, e x = x.swap := by
  have hmono : Monotone (e ∘ inl : α → α ⊕ α) := fun x y hxy ↦
    (he _ _).2 (inl_le_inl_iff.2 hxy)
  rcases forall_eq_inl_or_forall_eq_inr hmono hα with h | h
  · exact Or.inl (eq_self_of_sum_self hα rα he h)
  · refine Or.inr fun x ↦ ?_
    have key := eq_self_of_sum_self hα rα (preservesOrder_sumSwap.mul he) (fun a ↦ by
      obtain ⟨b, hb⟩ := h a
      exact ⟨b, by rw [Equiv.Perm.mul_apply, ← Function.comp_apply (f := e), hb]; rfl⟩) x
    rw [Equiv.Perm.mul_apply, sumSwap_apply] at key
    calc e x = (e x).swap.swap := (swap_swap _).symm
      _ = x.swap := by rw [key]

/-- The order automorphisms of two copies of a rigid poset connected by zigzags commute. -/
theorem orderAutomorphismsCommute_sum_self (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (rα : OrderRigid α) : OrderAutomorphismsCommute (α ⊕ α) := by
  intro e f he hf x
  rcases eq_self_or_eq_swap_of_sum_self hα rα he with h₁ | h₁ <;>
    rcases eq_self_or_eq_swap_of_sum_self hα rα hf with h₂ | h₂ <;>
    simp only [h₁, h₂]

end Order

section Topology

/-- A sum of two nonempty spaces is not preconnected. -/
theorem not_preconnectedSpace_sum [TopologicalSpace α] [TopologicalSpace β] [Nonempty α]
    [Nonempty β] : ¬ PreconnectedSpace (α ⊕ β) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty α›
  obtain ⟨b⟩ := ‹Nonempty β›
  rcases isClopen_iff.1 (isClopen_range_inl (X := α) (Y := β)) with h' | h'
  · exact (h' ▸ mem_range_self a : inl a ∈ (∅ : Set (α ⊕ β)))
  · have : inr b ∈ range (inl : α → α ⊕ β) := h' ▸ mem_univ _
    obtain ⟨_, h''⟩ := this
    exact inl_ne_inr h''

/-- Exchanging the two summands by constant maps gives a continuous self-map of a sum of two
nonempty spaces without fixed points. -/
theorem not_fixedPointProperty_sum [TopologicalSpace α] [TopologicalSpace β] [Nonempty α]
    [Nonempty β] : ¬ FixedPointProperty (α ⊕ β) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty α›
  obtain ⟨b⟩ := ‹Nonempty β›
  obtain ⟨x, hx⟩ := h.out (Sum.elim (fun _ ↦ inr b) (fun _ ↦ inl a))
    (continuous_const.sumElim continuous_const)
  rcases x with x | x <;> simp at hx

/-- The exchange of two copies of a nonempty space is a homeomorphism without fixed points. -/
theorem not_homeomorphismFixedPointProperty_sum_self [TopologicalSpace α] :
    ¬ HomeomorphismFixedPointProperty (α ⊕ α) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm α α)
  exact sumSwap_apply_ne x hx

/-- Two copies of a nonempty space are not rigid: their exchange is a homeomorphism. -/
theorem not_rigidSpace_sum_self [TopologicalSpace α] [Nonempty α] : ¬ RigidSpace (α ⊕ α) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty α›
  have := DFunLike.congr_fun (h.out (Homeomorph.sumComm α α)) (inl a)
  simp only [Homeomorph.coe_sumComm, swap_inl, Homeomorph.refl_apply, id_eq, reduceCtorEq] at this

variable [PartialOrder α] [PartialOrder β] [TopologicalSpace α] [TopologicalSpace β]
  [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- The sum topology of two upper set topologies is the upper set topology of the sum order. -/
instance instIsUpperSetSum : Topology.IsUpperSet (α ⊕ β) := by
  refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
  change IsOpen s ↔ IsUpperSet s
  rw [isOpen_sum_iff, Topology.IsUpperSet.isOpen_iff_isUpperSet,
    Topology.IsUpperSet.isOpen_iff_isUpperSet, isUpperSet_sum_iff]

/-- A sum of two spaces is normal exactly when both are. -/
theorem normalSpace_sum_iff [Finite α] [Finite β] :
    NormalSpace (α ⊕ β) ↔ NormalSpace α ∧ NormalSpace β := by
  simp only [FiniteT0.normalSpace_iff_unique_minimum_below, Sum.forall, isMin_inl_iff,
    isMin_inr_iff, inl_le_inl_iff, inr_le_inr_iff, not_inl_le_inr, not_inr_le_inl,
    inl.injEq, inr.injEq, IsEmpty.forall_iff, implies_true, and_true, true_and]

/-- A sum of two spaces is completely normal exactly when both are. -/
theorem completelyNormalSpace_sum_iff :
    CompletelyNormalSpace (α ⊕ β) ↔ CompletelyNormalSpace α ∧ CompletelyNormalSpace β := by
  simp only [FiniteT0.completelyNormalSpace_iff_comparable_below, Sum.forall, inl_le_inl_iff,
    inr_le_inr_iff, not_inl_le_inr, not_inr_le_inl, IsEmpty.forall_iff, implies_true, and_true,
    true_and, or_false]

/-- A sum of two finite spaces is extremally disconnected exactly when both are. -/
theorem extremallyDisconnected_sum_iff [Finite α] [Finite β] :
    ExtremallyDisconnected (α ⊕ β) ↔ ExtremallyDisconnected α ∧ ExtremallyDisconnected β := by
  simp only [FiniteT0.extremallyDisconnected_iff_unique_maximum_above, Sum.forall,
    isMax_inl_iff, isMax_inr_iff, inl_le_inl_iff, inr_le_inr_iff, not_inl_le_inr,
    not_inr_le_inl, inl.injEq, inr.injEq, IsEmpty.forall_iff, implies_true, and_true, true_and]

/-- A sum of two spaces is semiregular exactly when both are. -/
theorem semiregularSpace_sum_iff :
    SemiregularSpace (α ⊕ β) ↔ SemiregularSpace α ∧ SemiregularSpace β := by
  simp only [FiniteT0.semiregularSpace_iff_common_upper_bounds, Sum.forall, Sum.exists,
    inl_le_inl_iff, inr_le_inr_iff, not_inl_le_inr, not_inr_le_inl, false_and, and_false,
    exists_false, or_false, false_or, IsEmpty.forall_iff, implies_true, and_true, true_and]
  constructor
  · rintro ⟨h₁, h₂⟩
    exact ⟨fun x ↦ (h₁ x).1, fun x ↦ (h₂ x).2⟩
  · rintro ⟨h₁, h₂⟩
    exact ⟨fun x ↦ ⟨h₁ x, fun b h ↦ h b le_rfl⟩, fun x ↦ ⟨fun a h ↦ h a le_rfl, h₂ x⟩⟩

/-- A sum of two finite spaces has covering dimension at most one exactly when both do. -/
theorem dimAtMostOneSpace_sum_iff [Finite α] [Finite β] :
    DimAtMostOneSpace (α ⊕ β) ↔ DimAtMostOneSpace α ∧ DimAtMostOneSpace β := by
  simp only [dimAtMostOneSpace_iff, Sum.forall, minimalBelow_inl, minimalBelow_inr,
    ncard_image_of_injective _ inl_injective, ncard_image_of_injective _ inr_injective]

/-- An order isomorphism between upper set topologies is a homeomorphism. -/
def _root_.OrderIso.toHomeomorphOfIsUpperSet (e : α ≃o β) : α ≃ₜ β where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.1 e.monotone
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.1 e.symm.monotone

/-- A sum of two connected, rigid, non-homeomorphic spaces with upper set topologies is rigid. -/
theorem rigidSpace_sum [PreconnectedSpace α] [PreconnectedSpace β] [RigidSpace α] [RigidSpace β]
    (hiso : IsEmpty (α ≃ₜ β)) : RigidSpace (α ⊕ β) :=
  rigidSpace_iff.2 (orderRigid_sum (FiniteT0.preconnectedSpace_iff_comparability.1 ‹_›)
    (FiniteT0.preconnectedSpace_iff_comparability.1 ‹_›)
    ⟨fun e ↦ hiso.false e.toHomeomorphOfIsUpperSet⟩ (rigidSpace_iff.1 ‹_›)
    (rigidSpace_iff.1 ‹_›))

/-- Two copies of a connected rigid space with the upper set topology have an abelian
homeomorphism group. -/
theorem abelianHomeomorphismGroup_sum_self [PreconnectedSpace α] [RigidSpace α] :
    AbelianHomeomorphismGroup (α ⊕ α) :=
  abelianHomeomorphismGroup_iff.2 (orderAutomorphismsCommute_sum_self
    (FiniteT0.preconnectedSpace_iff_comparability.1 ‹_›) (rigidSpace_iff.1 ‹_›))

end Topology

example : ¬ RigidSpace (WithUpperSet (Fin 2) ⊕ WithUpperSet (Fin 2)) := not_rigidSpace_sum_self

end TopologyByExample.FinitePoset

end

end _Consolidated_005

-- Source: TopologyByExample.Slices.FiniteT0.ConstructionsSuspension
section _Consolidated_006

/-!
# The non-Hausdorff suspension of a finite poset

The non-Hausdorff suspension `Suspension V` of a partial order `V` adjoins two new incomparable
points, both lying below every point of `V`. With the topology of upper sets, the two new points
are closed and every open set containing one of them contains all of `V`.

Every point of the suspension has at most two minimal points below it, so the suspension has
covering dimension at most one. A monotone self-map of the suspension either fixes one of the two
new points or maps `V` into itself, so the fixed-point property passes from `V` to its
suspension.

## Main results

* `TopologyByExample.FinitePoset.Suspension.dimAtMostOneSpace`: the suspension has covering
  dimension at most one.
* `TopologyByExample.FinitePoset.Suspension.orderFixedPointProperty`,
  `TopologyByExample.FinitePoset.Suspension.fixedPointProperty`: the fixed-point property passes
  from `V` to its suspension.
* `TopologyByExample.FinitePoset.Suspension.connectedSpace`: the suspension of a nonempty poset is
  connected.
* `TopologyByExample.FinitePoset.Suspension.not_normalSpace` and its companions: the suspension of
  a nonempty poset is neither normal, completely normal, semiregular, ultraconnected, hereditarily
  connected nor discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-- The non-Hausdorff suspension of `V`: two new points `bot false` and `bot true` together with
a copy of `V`. -/
inductive Suspension (V : Type*) where
  /-- One of the two new points. -/
  | bot (b : Bool) : Suspension V
  /-- A point of `V`. -/
  | of (v : V) : Suspension V
  deriving DecidableEq

namespace Suspension

variable {V : Type*}

/-- The suspension as a sum of `Bool` and `V`. -/
def equivSum : Suspension V ≃ Bool ⊕ V where
  toFun
    | bot b => .inl b
    | of v => .inr v
  invFun
    | .inl b => bot b
    | .inr v => of v
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

instance [Finite V] : Finite (Suspension V) := Finite.of_equiv _ equivSum.symm

instance [Fintype V] : Fintype (Suspension V) := Fintype.ofEquiv _ equivSum.symm

/-- The order of the suspension: the new points are incomparable with each other and lie below
every point of `V`. -/
protected def Le [LE V] : Suspension V → Suspension V → Prop
  | bot a, bot b => a = b
  | bot _, of _ => True
  | of _, bot _ => False
  | of v, of w => v ≤ w

instance [PartialOrder V] : PartialOrder (Suspension V) where
  le := Suspension.Le
  le_refl x := by cases x <;> simp [Suspension.Le]
  le_trans x y z hxy hyz := by
    cases x <;> cases y <;> cases z <;>
      first
      | exact trivial
      | exact hxy.elim
      | exact hyz.elim
      | exact Eq.trans hxy hyz
      | exact le_trans (α := V) hxy hyz
  le_antisymm x y hxy hyx := by
    cases x <;> cases y
    · exact congrArg bot hxy
    · exact hyx.elim
    · exact hxy.elim
    · exact congrArg of (le_antisymm (α := V) hxy hyx)

variable [PartialOrder V]

@[simp] theorem bot_le_bot {a b : Bool} : (bot a : Suspension V) ≤ bot b ↔ a = b := Iff.rfl

@[simp] theorem bot_le_of (a : Bool) (v : V) : (bot a : Suspension V) ≤ of v := trivial

@[simp] theorem not_of_le_bot (v : V) (a : Bool) : ¬ (of v : Suspension V) ≤ bot a := id

@[simp] theorem of_le_of {v w : V} : (of v : Suspension V) ≤ of w ↔ v ≤ w := Iff.rfl

/-- Every point above a point of `V` is a point of `V`. -/
theorem exists_eq_of_of_le {v : V} {y : Suspension V} (h : of v ≤ y) : ∃ w, y = of w := by
  cases y with
  | bot b => exact absurd h (not_of_le_bot v b)
  | of w => exact ⟨w, rfl⟩

/-- The points of the suspension below which nothing else lies are the two new points. -/
theorem isMin_iff {x : Suspension V} : IsMin x ↔ ∃ b, x = bot b := by
  constructor
  · intro hx
    cases x with
    | bot b => exact ⟨b, rfl⟩
    | of v => exact absurd (hx (bot_le_of false v)) (not_of_le_bot v false)
  · rintro ⟨b, rfl⟩ y hy
    cases y with
    | bot c => exact le_of_eq ((bot_le_bot.1 hy).symm ▸ rfl)
    | of v => exact absurd hy (not_of_le_bot v b)

/-- Every minimal point of the suspension is one of the two new points. -/
theorem eq_bot_of_isMin {x : Suspension V} (hx : IsMin x) : ∃ b, x = bot b := by
  cases x with
  | bot b => exact ⟨b, rfl⟩
  | of v => exact absurd (hx (bot_le_of false v)) (not_of_le_bot v false)

/-- At most two minimal points lie below any point of the suspension. -/
theorem ncard_minimalBelow_le_two [Finite V] (x : Suspension V) :
    (minimalBelow x).ncard ≤ 2 := by
  have hsub : minimalBelow x ⊆ ({bot false, bot true} : Set (Suspension V)) := by
    rintro y ⟨hy, -⟩
    obtain ⟨b, rfl⟩ := eq_bot_of_isMin hy
    cases b <;> simp
  exact (ncard_le_ncard hsub (toFinite _)).trans ((ncard_insert_le _ _).trans (by simp))

/-- The fixed-point property for monotone maps passes from `V` to its suspension. -/
theorem orderFixedPointProperty (h : OrderFixedPointProperty V) :
    OrderFixedPointProperty (Suspension V) := by
  intro f hf
  have hV (hof : ∀ v, ∃ w, f (of v) = of w) : ∃ x, f x = x := by
    choose g hg using hof
    obtain ⟨v, hv⟩ := h g fun a b hab ↦ by
      have hle := hf (of a) (of b) hab
      rwa [hg, hg, of_le_of] at hle
    exact ⟨of v, by rw [hg, hv]⟩
  have habove (b : Bool) (w : V) (hb : f (bot b) = of w) : ∃ x, f x = x :=
    hV fun v ↦ exists_eq_of_of_le (hb ▸ hf _ _ (bot_le_of b v))
  cases h0 : f (bot false) with
  | of w => exact habove false w h0
  | bot b₀ =>
    cases h1 : f (bot true) with
    | of w => exact habove true w h1
    | bot b₁ =>
      cases b₀
      · exact ⟨bot false, h0⟩
      cases b₁
      · refine hV fun v ↦ ?_
        have h₀ := h0 ▸ hf _ _ (bot_le_of false v)
        have h₁ := h1 ▸ hf _ _ (bot_le_of true v)
        cases hfv : f (of v) with
        | of w => exact ⟨w, rfl⟩
        | bot c =>
          rw [hfv, bot_le_bot] at h₀ h₁
          exact absurd (h₀.trans h₁.symm) (by decide)
      · exact ⟨bot true, h1⟩

/-- The suspension carries the topology of upper sets. -/
instance : TopologicalSpace (Suspension V) := Topology.upperSet _

instance : Topology.IsUpperSet (Suspension V) := ⟨rfl⟩

variable [TopologicalSpace (Suspension V)] [Topology.IsUpperSet (Suspension V)]

/-- The suspension has covering dimension at most one. -/
theorem dimAtMostOneSpace [Finite V] : DimAtMostOneSpace (Suspension V) :=
  dimAtMostOneSpace_iff.2 ncard_minimalBelow_le_two

/-- The fixed-point property passes from `V` to its suspension. -/
theorem fixedPointProperty (h : OrderFixedPointProperty V) :
    FixedPointProperty (Suspension V) :=
  fixedPointProperty_iff.2 (orderFixedPointProperty h)

/-- The fixed-point property passes from `V`, with any upper set topology, to its suspension. -/
theorem fixedPointProperty_of_fixedPointProperty [TopologicalSpace V] [Topology.IsUpperSet V]
    [FixedPointProperty V] : FixedPointProperty (Suspension V) :=
  fixedPointProperty (fixedPointProperty_iff.1 ‹_›)

/-- The two new points are not comparable, so the suspension is not hereditarily connected. -/
theorem not_hereditarilyConnectedSpace : ¬ HereditarilyConnectedSpace (Suspension V) := by
  rw [FiniteT0.hereditarilyConnectedSpace_iff_comparable]
  intro h
  rcases h (bot false) (bot true) with h' | h' <;> simp at h'

variable [Nonempty V]

/-- The suspension of a nonempty poset is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  have hbase (x : Suspension V) : Relation.EqvGen (· ≤ ·) (bot false) x := by
    cases x with
    | of v => exact .rel _ _ (bot_le_of false v)
    | bot b =>
      exact .trans _ (of v₀) _ (.rel _ _ (bot_le_of false v₀))
        (.symm _ _ (.rel _ _ (bot_le_of b v₀)))
  exact FiniteT0.preconnectedSpace_iff_comparability.2 fun x y ↦
    .trans _ _ _ (.symm _ _ (hbase x)) (hbase y)

/-- The suspension of a nonempty poset is connected. -/
theorem connectedSpace : ConnectedSpace (Suspension V) :=
  have := preconnectedSpace (V := V)
  ⟨⟨bot false⟩⟩

/-- The two new points lie below a common point but are not comparable, so the suspension of a
nonempty poset is not completely normal. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.completelyNormalSpace_iff_comparable_below]
  intro h
  rcases h (of v₀) (bot false) (bot true) (bot_le_of _ _) (bot_le_of _ _) with h' | h' <;>
    simp at h'

/-- The two new points are distinct minimal points below a common point, so the suspension of a
nonempty finite poset is not normal. -/
theorem not_normalSpace [Finite V] : ¬ NormalSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.normalSpace_iff_unique_minimum_below]
  intro h
  have := h (of v₀) (bot false) (bot true) (isMin_iff.2 ⟨_, rfl⟩) (isMin_iff.2 ⟨_, rfl⟩)
    (bot_le_of _ _) (bot_le_of _ _)
  simp only [bot.injEq, Bool.false_eq_true] at this

omit [Nonempty V] in
/-- The suspension of a finite poset is not ultraconnected: it has two closed points. -/
theorem not_ultraconnectedSpace [Finite V] : ¬ UltraconnectedSpace (Suspension V) := by
  rw [FiniteT0.ultraconnectedSpace_iff_minima_subsingleton]
  intro h
  have := h (isMin_iff.2 ⟨false, rfl⟩) (isMin_iff.2 ⟨true, rfl⟩)
  simp only [bot.injEq, Bool.false_eq_true] at this

/-- The suspension of a nonempty poset is not semiregular: every open set containing a new point
is dense. -/
theorem not_semiregularSpace : ¬ SemiregularSpace (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.semiregularSpace_iff_common_upper_bounds]
  intro h
  have := h (bot true) (bot false) fun z _ ↦ by
    cases z with
    | bot b => exact ⟨of v₀, bot_le_of _ _, bot_le_of _ _⟩
    | of u => exact ⟨of u, bot_le_of _ _, le_rfl⟩
  simp only [bot_le_bot, Bool.true_eq_false] at this

/-- The suspension of a nonempty poset is not discrete. -/
theorem not_discreteTopology : ¬ DiscreteTopology (Suspension V) := by
  obtain ⟨v₀⟩ := ‹Nonempty V›
  rw [FiniteT0.discreteTopology_iff_le_eq]
  intro h
  exact absurd (h _ _ (bot_le_of false v₀)) (by simp only [reduceCtorEq, not_false_eq_true])

end Suspension

example : DimAtMostOneSpace (Suspension (Fin 3)) := Suspension.dimAtMostOneSpace

example : FixedPointProperty (Suspension (Suspension (Fin 1))) :=
  Suspension.fixedPointProperty (Suspension.orderFixedPointProperty (by decide))

end TopologyByExample.FinitePoset

end

end _Consolidated_006

-- Source: TopologyByExample.Slices.FiniteT0.Constructions
section _Consolidated_007

/-!
# Constructions of finite posets

Three constructions on finite posets with the topology of upper sets, used to realize
combinations of properties of finite T₀ spaces: the non-Hausdorff suspension, disjoint unions, and
the semiregularization obtained by adjoining a new maximal point above each non-maximal point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

end _Consolidated_007

-- Source: TopologyByExample.Slices.FiniteT0.McCordGluing
section _Consolidated_008

/-!
# Gluing singular homology comparisons across open covers

A map inducing isomorphisms on the singular homology of the two inverse
images and their intersection induces an isomorphism on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Set
open scoped ContinuousMap

namespace TopologyByExample.McCord

universe u

variable {R : Type} [CommRing R]
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private def mapSmallSimplex (f : C(X, Y)) (U V : Set Y) (n : ℕ) :
    SmallSimplex (f ⁻¹' U) (f ⁻¹' V) n → SmallSimplex U V n :=
  fun t ↦ ⟨f.comp t.val, by
    rcases t.property with h | h
    · left
      rintro _ ⟨x, rfl⟩
      exact h ⟨x, rfl⟩
    · right
      rintro _ ⟨x, rfl⟩
      exact h ⟨x, rfl⟩⟩

private def mapSmallChain (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) (n : ℕ) :
    SmallChain R (f ⁻¹' U) (f ⁻¹' V) n →ₗ[R] SmallChain R U V n :=
  Finsupp.lmapDomain R R (mapSmallSimplex f U V n)

private theorem mapSmallChain_comm (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y)
    (n : ℕ) :
    (smallChainIncl R U V n).comp (mapSmallChain R f U V n) =
      (concreteMapChain R f n).comp (smallChainIncl R (f ⁻¹' U) (f ⁻¹' V) n) := by
  apply Finsupp.lhom_ext'
  intro t
  apply LinearMap.ext
  intro r
  simp only [smallChainIncl, mapSmallChain, LinearMap.coe_comp, Function.comp_apply,
      Finsupp.lsingle_apply, Finsupp.lmapDomain_apply, mapSmallSimplex, Finsupp.mapDomain_single,
      concreteMapChain_single]

private def mapSmallComplex (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) :
    smallSingularChainComplex R (f ⁻¹' U) (f ⁻¹' V) ⟶ smallSingularChainComplex R U V where
  f n := ModuleCat.ofHom (mapSmallChain R f U V n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst i
    rw [smallSingularChainComplex_d_succ, smallSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro t
    apply smallChainIncl_injective R U V j
    change (smallChainIncl R U V j)
        (smallBoundary R U V j (mapSmallChain R f U V (j + 1) t)) =
      (smallChainIncl R U V j)
        (mapSmallChain R f U V j (smallBoundary R (f ⁻¹' U) (f ⁻¹' V) j t))
    rw [← LinearMap.comp_apply, smallChainIncl_comp_smallBoundary, LinearMap.comp_apply,
      show smallChainIncl R U V (j + 1) (mapSmallChain R f U V (j + 1) t) =
        concreteMapChain R f (j + 1) (smallChainIncl R _ _ (j + 1) t) from
        LinearMap.congr_fun (mapSmallChain_comm R f U V (j + 1)) t,
      ← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply,
      ← LinearMap.comp_apply (smallChainIncl R U V j), mapSmallChain_comm,
      LinearMap.comp_apply, ← LinearMap.comp_apply (smallChainIncl R _ _ j),
      smallChainIncl_comp_smallBoundary]
    rfl

private theorem mapSmallComplex_comm (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) :
    mapSmallComplex R f U V ≫ smallChainInclusion R U V =
      smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V) ≫ concreteSingularChainMap R f := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  exact ModuleCat.hom_ext (mapSmallChain_comm R f U V n)

/-- The product of two chain maps. -/
@[expose] def prodChainMap {K L K' L' : ChainComplex (ModuleCat.{u} R) ℕ}
    (f : K ⟶ K') (g : L ⟶ L') : prodChainComplex K L ⟶ prodChainComplex K' L' where
  f n := ModuleCat.ofHom ((f.f n).hom.prodMap (g.f n).hom)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    exact Prod.ext (congrArg (fun m : K.X i ⟶ K'.X j ↦ m a) (f.comm i j))
      (congrArg (fun m : L.X i ⟶ L'.X j ↦ m b) (g.comm i j))

/-- The product of two quasi-isomorphisms is a quasi-isomorphism. -/
theorem prodChainMap_quasiIso {K L K' L' : ChainComplex (ModuleCat.{u} R) ℕ}
    (f : K ⟶ K') (g : L ⟶ L') [QuasiIso f] [QuasiIso g] : QuasiIso (prodChainMap f g) := by
  rw [quasiIso_iff]
  intro n
  rw [quasiIsoAt_iff_isIso_homologyMap]
  let e := (prodChainComplexHomologyEquiv K L n).trans
    (((asIso (HomologicalComplex.homologyMap f n)).toLinearEquiv.prodCongr
      (asIso (HomologicalComplex.homologyMap g n)).toLinearEquiv).trans
        (prodChainComplexHomologyEquiv K' L' n).symm)
  suffices he : HomologicalComplex.homologyMap (prodChainMap f g) n =
      ModuleCat.ofHom e.toLinearMap by
    rw [he]
    exact (LinearEquiv.toModuleIso e).isIso_hom
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply (prodChainComplexHomologyEquiv K' L' n).injective
  change (_, _) = (prodChainComplexHomologyEquiv K' L' n) (e x)
  simp only [e, LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply,
    LinearEquiv.prodCongr_apply, Iso.toLinearEquiv_apply, asIso_hom]
  apply Prod.ext
  · change (_ ≫ HomologicalComplex.homologyMap (prodChainFst K' L') n) x =
      (HomologicalComplex.homologyMap (prodChainFst K L) n ≫
        HomologicalComplex.homologyMap f n) x
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp]
    rfl
  · change (_ ≫ HomologicalComplex.homologyMap (prodChainSnd K' L') n) x =
      (HomologicalComplex.homologyMap (prodChainSnd K L) n ≫
        HomologicalComplex.homologyMap g n) x
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp]
    rfl

/-- Naturality on the short exact sequence of concrete Mayer–Vietoris chain complexes. -/
def mapMayerVietorisShortComplex (R : Type) [CommRing R] (f : C(X, Y)) (U V : Set Y) :
    mayerVietorisShortComplex R (f ⁻¹' U) (f ⁻¹' V) ⟶ mayerVietorisShortComplex R U V where
  τ₁ := concreteSingularChainMap R (f.restrictPreimage (U ∩ V))
  τ₂ := prodChainMap (concreteSingularChainMap R (f.restrictPreimage U))
    (concreteSingularChainMap R (f.restrictPreimage V))
  τ₃ := mapSmallComplex R f U V
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
    apply ModuleCat.hom_ext
    apply Finsupp.lhom_ext'
    intro t
    apply LinearMap.ext
    intro r
    apply Prod.ext <;>
      simp only [mayerVietorisShortComplex, prodChainMap, prodChainInl, prodChainInr,
        Preadditive.comp_sub, HomologicalComplex.sub_f_apply, HomologicalComplex.comp_f,
        concreteSingularChainMap_f, ModuleCat.hom_sub, ModuleCat.hom_comp,
        ConcreteCategory.hom_ofHom, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        LinearMap.sub_apply, Prod.fst_sub, Prod.snd_sub, Preadditive.sub_comp, Category.assoc,
        concreteMapChain_single, LinearMap.inl_apply, LinearMap.inr_apply, LinearMap.prodMap_apply,
        map_zero, sub_zero, zero_sub] <;>
      erw [concreteMapChain_single, concreteMapChain_single] <;> rfl
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    symm
    change mapSmallChain R f U V n
        (smallMapFromU R (f ⁻¹' U) (f ⁻¹' V) n a + smallMapFromV R (f ⁻¹' U) (f ⁻¹' V) n b) =
      smallMapFromU R U V n (concreteMapChain R (f.restrictPreimage U) n a) +
        smallMapFromV R U V n (concreteMapChain R (f.restrictPreimage V) n b)
    rw [map_add]
    congr 1
    · change ((mapSmallChain R f U V n).comp (smallMapFromU R (f ⁻¹' U) (f ⁻¹' V) n)) a = _
      rw [show (mapSmallChain R f U V n).comp (smallMapFromU R (f ⁻¹' U) (f ⁻¹' V) n) =
          (smallMapFromU R U V n).comp (concreteMapChain R (f.restrictPreimage U) n) by
        apply Finsupp.lhom_ext'
        intro t
        apply LinearMap.ext
        intro r
        simp only [mapSmallChain, smallMapFromU, LinearMap.coe_comp, Function.comp_apply,
            Finsupp.lsingle_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
            mapSmallSimplex, concreteMapChain_single]
        congr 1]
      rfl
    · change ((mapSmallChain R f U V n).comp (smallMapFromV R (f ⁻¹' U) (f ⁻¹' V) n)) b = _
      rw [show (mapSmallChain R f U V n).comp (smallMapFromV R (f ⁻¹' U) (f ⁻¹' V) n) =
          (smallMapFromV R U V n).comp (concreteMapChain R (f.restrictPreimage V) n) by
        apply Finsupp.lhom_ext'
        intro t
        apply LinearMap.ext
        intro r
        simp only [mapSmallChain, smallMapFromV, LinearMap.coe_comp, Function.comp_apply,
            Finsupp.lsingle_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
            mapSmallSimplex, concreteMapChain_single]
        congr 1]
      rfl

/-- If a continuous map induces singular homology isomorphisms on the inverse images of
both members of a binary open cover and their intersection, it does so globally. -/
theorem quasiIso_of_binaryOpenCover (R : Type) [CommRing R] (f : C(X, Y))
    (U V : Set Y) (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (hu : QuasiIso (concreteSingularChainMap R (f.restrictPreimage U)))
    (hv : QuasiIso (concreteSingularChainMap R (f.restrictPreimage V)))
    (huv : QuasiIso (concreteSingularChainMap R (f.restrictPreimage (U ∩ V)))) :
    QuasiIso (concreteSingularChainMap R f) := by
  have hpre : f ⁻¹' U ∪ f ⁻¹' V = univ := by rw [← preimage_union, hUV, preimage_univ]
  have qsmall : QuasiIso (mapSmallComplex R f U V) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃ (mapMayerVietorisShortComplex R f U V)
      (mayerVietorisShortExact R _ _) (mayerVietorisShortExact R _ _) huv
      (prodChainMap_quasiIso _ _)
  have qincl : QuasiIso (smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V)) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology R (hU.preimage f.continuous)
        (hV.preimage f.continuous) hpre n)
  have qincl' : QuasiIso (smallChainInclusion R U V) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology R hU hV hUV n)
  have : QuasiIso (smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V) ≫ concreteSingularChainMap R f) := by
    rw [← mapSmallComplex_comm]
    infer_instance
  exact quasiIso_of_comp_left (smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V)) _


/-- The concrete singular chain map is a quasi-isomorphism exactly when each
singular homology map is an isomorphism. -/
theorem quasiIso_concreteSingularChainMap_iff (R : Type) [CommRing R] (f : C(X, Y)) :
    QuasiIso (concreteSingularChainMap R f) ↔ ∀ n, IsIso (singularHomologyMap R f n) := by
  rw [quasiIso_iff]
  apply forall_congr'
  intro n
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have h := singularHomologyIsoConcrete_naturality R f n
  change singularHomologyMap R f n ≫ (singularHomologyIsoConcrete R Y n).hom =
    (singularHomologyIsoConcrete R X n).hom ≫
      HomologicalComplex.homologyMap (concreteSingularChainMap R f) n at h
  constructor
  · intro
    have : IsIso (singularHomologyMap R f n ≫ (singularHomologyIsoConcrete R Y n).hom) := by
      rw [h]
      infer_instance
    exact IsIso.of_isIso_comp_right _ (singularHomologyIsoConcrete R Y n).hom
  · intro
    have : IsIso ((singularHomologyIsoConcrete R X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap R f) n) := by
      rw [← h]
      infer_instance
    exact IsIso.of_isIso_comp_left (singularHomologyIsoConcrete R X n).hom _

/-- A homotopy equivalence induces a quasi-isomorphism on concrete singular chains. -/
theorem quasiIso_concreteSingularChainMap_of_homotopyEquiv (R : Type) [CommRing R]
    (e : X ≃ₕ Y) : QuasiIso (concreteSingularChainMap R e.toFun) := by
  rw [quasiIso_concreteSingularChainMap_iff]
  intro n
  exact (show SingularHomology R X n ≅ SingularHomology R Y n from {
    hom := singularHomologyMap R e.toFun n
    inv := singularHomologyMap R e.invFun n
    hom_inv_id := by
      rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R e.left_inv n,
        singularHomologyMap_id]
    inv_hom_id := by
      rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R e.right_inv n,
        singularHomologyMap_id] }).isIso_hom

/-- Every map between contractible spaces induces a singular homology isomorphism. -/
theorem quasiIso_concreteSingularChainMap_of_contractible (R : Type) [CommRing R]
    [ContractibleSpace X] [ContractibleSpace Y] (f : C(X, Y)) :
    QuasiIso (concreteSingularChainMap R f) := by
  obtain ⟨x, hx⟩ := id_nullhomotopic X
  obtain ⟨y, hy⟩ := id_nullhomotopic Y
  let e : X ≃ₕ Y := {
    toFun := f
    invFun := ContinuousMap.const Y x
    left_inv := hx.symm
    right_inv := by
      change (ContinuousMap.const Y (f x)).Homotopic (ContinuousMap.id Y)
      exact ((ContinuousMap.homotopic_const_iff).2 (PathConnectedSpace.joined _ _)).trans hy.symm }
  exact quasiIso_concreteSingularChainMap_of_homotopyEquiv R e

private theorem quasiIso_of_restrict_conjugate {X' Y' : Type u}
    [TopologicalSpace X'] [TopologicalSpace Y'] (f : C(X, Y)) (f' : C(X', Y'))
    (eX : X ≃ₜ X') (eY : Y ≃ₜ Y') (h : f'.comp eX.toContinuousMap = eY.toContinuousMap.comp f)
    (hf' : QuasiIso (concreteSingularChainMap R f')) :
    QuasiIso (concreteSingularChainMap R f) := by
  rw [quasiIso_concreteSingularChainMap_iff] at hf' ⊢
  have hX := (quasiIso_concreteSingularChainMap_iff R _).mp
    (quasiIso_concreteSingularChainMap_of_homotopyEquiv R eX.toHomotopyEquiv)
  have hY := (quasiIso_concreteSingularChainMap_iff R _).mp
    (quasiIso_concreteSingularChainMap_of_homotopyEquiv R eY.toHomotopyEquiv)
  intro n
  have e := congrArg (fun g : C(X, Y') ↦ singularHomologyMap R g n) h
  rw [singularHomologyMap_comp, singularHomologyMap_comp] at e
  have : IsIso (singularHomologyMap R eX.toContinuousMap n) := hX n
  have : IsIso (singularHomologyMap R eY.toContinuousMap n) := hY n
  have := hf' n
  have : IsIso (singularHomologyMap R f n ≫ singularHomologyMap R eY.toContinuousMap n) := by
    rw [← e]
    infer_instance
  exact IsIso.of_isIso_comp_right _ (singularHomologyMap R eY.toContinuousMap n)

private def subspaceWithin {A W : Set X} (hAW : A ⊆ W) :
    (Subtype.val ⁻¹' A : Set W) ≃ₜ A where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, hAW x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

private theorem quasiIso_restrictPreimage_inclusion (f : C(X, Y)) {A W : Set Y}
    (hAW : A ⊆ W) (h : QuasiIso (concreteSingularChainMap R (f.restrictPreimage A))) :
    QuasiIso (concreteSingularChainMap R ((f.restrictPreimage W).restrictPreimage
      (Subtype.val ⁻¹' A : Set W))) := by
  apply quasiIso_of_restrict_conjugate _ _ (subspaceWithin (preimage_mono hAW))
    (subspaceWithin hAW) _ h
  rfl

private theorem quasiIso_of_empty_target (R : Type) [CommRing R] (f : C(X, Y)) [IsEmpty Y] :
    QuasiIso (concreteSingularChainMap R f) := by
  let : IsEmpty X := Function.isEmpty f
  let e : X ≃ₜ Y := {
    toFun := f
    invFun := isEmptyElim
    left_inv := isEmptyElim
    right_inv := isEmptyElim
    continuous_toFun := f.continuous
    continuous_invFun := continuous_of_discreteTopology }
  exact quasiIso_concreteSingularChainMap_of_homotopyEquiv R e.toHomotopyEquiv

private def univWithin (X : Type u) [TopologicalSpace X] : X ≃ₜ (univ : Set X) where
  toFun x := ⟨x, mem_univ _⟩
  invFun := Subtype.val
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_id.subtype_mk _
  continuous_invFun := continuous_subtypeVal

private def preimageUniv (f : C(X, Y)) : X ≃ₜ (f ⁻¹' (univ : Set Y)) where
  toFun x := ⟨x, mem_univ _⟩
  invFun := Subtype.val
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_id.subtype_mk _
  continuous_invFun := continuous_subtypeVal

section Finite

open Topology
variable [PartialOrder Y] [Finite Y] [Topology.IsUpperSet Y]

private theorem quasiIso_on_uppers (R : Type) [CommRing R] (f : C(X, Y))
    (hprincipal : ∀ a : Y, QuasiIso (concreteSingularChainMap R (f.restrictPreimage (Ici a))))
    (W : Set Y) (hW : IsUpperSet W) :
    QuasiIso (concreteSingularChainMap R (f.restrictPreimage W)) := by
  classical
  induction W using (measure (Set.ncard : Set Y → ℕ)).wf.induction with
  | h W ih =>
    by_cases hw : W.Nonempty
    · obtain ⟨a, ha⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ W) hw
      have hAW : Ici a ⊆ W := fun x hx ↦ hW hx ha.1
      by_cases h_eq : W = Ici a
      · rw [h_eq]
        exact hprincipal a
      let A : Set Y := Ici a
      let B : Set Y := W \ {a}
      have hB : IsUpperSet B := by
        intro x y hxy hx
        refine ⟨hW hxy hx.1, fun hy ↦ hx.2 ?_⟩
        have hy' : y = a := hy
        have hxa : x ≤ a := hy' ▸ hxy
        exact le_antisymm hxa (ha.2 hx.1 hxa)
      have hBW : B ⊆ W := sdiff_subset
      have hABW : A ∩ B ⊆ W := inter_subset_right.trans hBW
      have hltB : B ⊂ W := ⟨hBW, fun h ↦ (h ha.1).2 rfl⟩
      have hltAB : A ∩ B ⊂ W := (inter_subset_right : A ∩ B ⊆ B).trans_ssubset hltB
      let A' : Set W := Subtype.val ⁻¹' A
      let B' : Set W := Subtype.val ⁻¹' B
      have hA' : IsOpen A' :=
        (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)).preimage
          continuous_subtypeVal
      have hB' : IsOpen B' :=
        (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hB).preimage continuous_subtypeVal
      have hcov : A' ∪ B' = univ := by
        apply eq_univ_of_forall
        intro x
        by_cases hx : (x : Y) = a
        · left
          change a ≤ (x : Y)
          rw [hx]
        · exact Or.inr ⟨x.property, hx⟩
      apply quasiIso_of_binaryOpenCover R (f.restrictPreimage W) A' B' hA' hB' hcov
      · exact quasiIso_restrictPreimage_inclusion f hAW (hprincipal a)
      · exact quasiIso_restrictPreimage_inclusion f hBW
          (ih B (ncard_lt_ncard hltB) hB)
      · exact quasiIso_restrictPreimage_inclusion f hABW
          (ih (A ∩ B) (ncard_lt_ncard hltAB) ((IsUpperSet.Ici a).inter hB))
    · have he : W = ∅ := not_nonempty_iff_eq_empty.mp hw
      subst W
      exact quasiIso_of_empty_target R _

/-- For a finite partial order with the upper-set topology, a map inducing a singular
homology isomorphism over every principal open set induces one globally. -/
theorem quasiIso_of_principalOpen (R : Type) [CommRing R] (f : C(X, Y))
    (hprincipal : ∀ a : Y, QuasiIso (concreteSingularChainMap R (f.restrictPreimage (Ici a)))) :
    QuasiIso (concreteSingularChainMap R f) :=
  quasiIso_of_restrict_conjugate f _ (preimageUniv f) (univWithin Y) rfl
    (quasiIso_on_uppers R f hprincipal univ isUpperSet_univ)

end Finite

end TopologyByExample.McCord

end

end _Consolidated_008

-- Source: TopologyByExample.Slices.FiniteT0.HomologyGluing
section _Consolidated_009

/-!
# Order chains compute the singular homology of a finite space

For a finite partial order `P` with the upper-set topology, the comparison chain map
`OrderHomology.comparison P` from the rational chain complex of the order complex of `P` to the
singular chain complex of `P` is a quasi-isomorphism (`OrderHomology.quasiIso_comparison`): the
singular rational homology of a finite T₀ space is the simplicial homology of the order complex of
its specialization order.

The proof is McCord's local-to-global argument (*Singular homology groups and homotopy groups of
finite topological spaces*, Duke Math. J. 33 (1966), not checked against the source), done at the
level of chains, by induction on upper sets `W`. If `a` is minimal in `W` and `W ≠ ↑a`, the open
sets `A = ↑a` and `B = W \ {a}` cover `W`, and every chain of `W` lies in `A` or in `B`. The order
complex then has a Mayer–Vietoris short exact sequence on the nose (`orderMVShortComplex`), which
the comparison maps to the singular Mayer–Vietoris sequence of `{A, B}`-small chains
(`mvComparison`). The five lemma and the small-chains theorem
(`TopologyByExample.isIso_smallChainInclusion_homology`) reduce the claim for `W` to `A`, `B` and
`A ∩ B`; the principal upper set `A` is the base case
(`TopologyByExample.Slices.FiniteT0.HomologyCone`).

The argument mirrors `TopologyByExample.McCord.quasiIso_of_principalOpen` in
`TopologyByExample.Slices.FiniteT0.McCordGluing`, and uses its products of chain maps
(`McCord.prodChainMap`, `McCord.prodChainMap_quasiIso`).

## Main results

* `OrderHomology.orderMVShortExact`: the Mayer–Vietoris sequence of order complexes is exact.
* `OrderHomology.quasiIso_comparison_of_cover`: the gluing step.
* `OrderHomology.quasiIso_comparison`: the comparison is a quasi-isomorphism.
* `OrderHomology.homologyIsoSingularHomology`: `Hₙ` of the order complex is `Hₙ(P; ℚ)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

/-! ### Chains inside a subset -/

namespace TopologyByExample.FiniteT0.Lefschetz.Chain

variable {P : Type u} [PartialOrder P] {k : ℕ}

theorem map_injective {Q : Type u} [PartialOrder Q] (f : P ↪o Q) :
    Function.Injective (map f : Chain P k → Chain Q k) := fun _ _ h ↦
  Chain.ext (Finset.map_injective f.toEmbedding (congrArg Chain.carrier h))

open Classical in
/-- A chain of `P` contained in `U`, as a chain of `U`. -/
def restrict (s : Chain P k) (U : Set P) (h : ∀ x ∈ s.carrier, x ∈ U) : Chain U k where
  carrier := s.carrier.subtype (· ∈ U)
  isChain := fun x hx y hy hne ↦
    s.isChain (Finset.mem_subtype.mp hx) (Finset.mem_subtype.mp hy) fun h ↦ hne (Subtype.ext h)
  card_eq := by rw [Finset.card_subtype, Finset.filter_true_of_mem h, s.card_eq]

theorem map_restrict (s : Chain P k) (U : Set P) (h : ∀ x ∈ s.carrier, x ∈ U) :
    (s.restrict U h).map (OrderEmbedding.subtype (· ∈ U)) = s := by
  classical
  exact Chain.ext (Finset.subtype_map_of_mem h)

end TopologyByExample.FiniteT0.Lefschetz.Chain

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

variable {P : Type u} [PartialOrder P]

/-- The inclusion of a subset, as an order embedding. -/
abbrev inclSub (U : Set P) : U ↪o P := OrderEmbedding.subtype (· ∈ U)

/-- The inclusion of `U ∩ V` into `U`, as an order embedding. -/
def inclInterLeft (U V : Set P) : ↥(U ∩ V) ↪o U :=
  OrderEmbedding.ofMapLEIff (Set.inclusion inter_subset_left) fun _ _ ↦ Iff.rfl

/-- The inclusion of `U ∩ V` into `V`, as an order embedding. -/
def inclInterRight (U V : Set P) : ↥(U ∩ V) ↪o V :=
  OrderEmbedding.ofMapLEIff (Set.inclusion inter_subset_right) fun _ _ ↦ Iff.rfl

theorem inclInterLeft_trans (U V : Set P) :
    (inclInterLeft U V).trans (inclSub U) = inclSub (U ∩ V) := RelEmbedding.ext fun _ ↦ rfl

theorem inclInterRight_trans (U V : Set P) :
    (inclInterRight U V).trans (inclSub V) = inclSub (U ∩ V) := RelEmbedding.ext fun _ ↦ rfl

theorem mapChainSpace_comp {Q R : Type u} [PartialOrder Q] [PartialOrder R] (f : P ↪o Q)
    (g : Q ↪o R) (k : ℕ) :
    mapChainSpace g k ∘ₗ mapChainSpace f k = mapChainSpace (f.trans g) k := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
      Chain.map_map]

theorem mapChainSpace_injective {Q : Type u} [PartialOrder Q] (f : P ↪o Q) (k : ℕ) :
    Function.Injective (mapChainSpace f k) :=
  Finsupp.mapDomain_injective (Chain.map_injective f)

/-- A chain-space vector comes from `U` exactly when all the chains in its support lie in `U`. -/
theorem mem_range_mapChainSpace_inclSub {U : Set P} {k : ℕ} {z : ChainSpace P k} :
    z ∈ LinearMap.range (mapChainSpace (inclSub U) k) ↔
      ∀ s ∈ z.support, ∀ x ∈ s.carrier, x ∈ U := by
  classical
  constructor
  · rintro ⟨a, rfl⟩ s hs x hx
    obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.mp hx
    exact y.property
  · intro h
    refine ⟨Finsupp.comapDomain (Chain.map (inclSub U)) z (Chain.map_injective _).injOn, ?_⟩
    refine Finsupp.mapDomain_comapDomain _ (Chain.map_injective _) z fun s hs ↦ ?_
    exact ⟨s.restrict U (h s hs), Chain.map_restrict s U (h s hs)⟩

/-! ### The Mayer–Vietoris sequence of order complexes -/

variable (U V : Set P)

/-- The first map of the Mayer–Vietoris sequence of order complexes, `c ↦ (c, -c)`. -/
def orderMVIn : orderChainComplex ↥(U ∩ V) ⟶
    prodChainComplex (orderChainComplex U) (orderChainComplex V) :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace (inclInterLeft U V) (n + 1)).prod
      (-mapChainSpace (inclInterRight U V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ Prod.ext ?_ ?_)
    · change ((orderChainComplex U).d (n + 1) n).hom _ =
        mapChainSpace (inclInterLeft U V) (n + 1) (((orderChainComplex _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
      exact congr($(boundary_comp_mapChainSpace (inclInterLeft U V) (n + 1)) c)
    · change ((orderChainComplex V).d (n + 1) n).hom (-_) =
        -mapChainSpace (inclInterRight U V) (n + 1) (((orderChainComplex _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom,
        map_neg]
      exact congr(-$(boundary_comp_mapChainSpace (inclInterRight U V) (n + 1)) c)

/-- The second map of the Mayer–Vietoris sequence of order complexes, `(a, b) ↦ a + b`. -/
def orderMVOut : prodChainComplex (orderChainComplex U) (orderChainComplex V) ⟶
    orderChainComplex P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace (inclSub U) (n + 1)).coprod
      (mapChainSpace (inclSub V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun ab ↦ ?_)
    change ((orderChainComplex P).d (n + 1) n).hom (mapChainSpace (inclSub U) (n + 2) ab.1 +
        mapChainSpace (inclSub V) (n + 2) ab.2) =
      mapChainSpace (inclSub U) (n + 1) (((orderChainComplex U).d (n + 1) n).hom ab.1) +
        mapChainSpace (inclSub V) (n + 1) (((orderChainComplex V).d (n + 1) n).hom ab.2)
    rw [orderChainComplex_d, orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom,
      ModuleCat.hom_ofHom, ModuleCat.hom_ofHom, map_add]
    exact congr($(boundary_comp_mapChainSpace (inclSub U) (n + 1)) ab.1 +
      $(boundary_comp_mapChainSpace (inclSub V) (n + 1)) ab.2)

/-- The Mayer–Vietoris short complex of order chain complexes
`0 ⟶ C(U ∩ V) ⟶ C(U) × C(V) ⟶ C(P) ⟶ 0`. -/
abbrev orderMVShortComplex : ShortComplex (ChainComplex (ModuleCat.{u} ℚ) ℕ) where
  X₁ := orderChainComplex ↥(U ∩ V)
  X₂ := prodChainComplex (orderChainComplex U) (orderChainComplex V)
  X₃ := orderChainComplex P
  f := orderMVIn U V
  g := orderMVOut U V
  zero := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change mapChainSpace (inclSub U) (n + 1) (mapChainSpace (inclInterLeft U V) (n + 1) c) +
      mapChainSpace (inclSub V) (n + 1) (-mapChainSpace (inclInterRight U V) (n + 1) c) = 0
    rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
      mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]

theorem orderMV_f_apply (n : ℕ) (c : ChainSpace ↥(U ∩ V) (n + 1)) :
    (orderMVShortComplex U V).f.f n c =
      (mapChainSpace (inclInterLeft U V) (n + 1) c,
        -mapChainSpace (inclInterRight U V) (n + 1) c) := rfl

theorem orderMV_g_apply (n : ℕ) (a : ChainSpace U (n + 1)) (b : ChainSpace V (n + 1)) :
    (orderMVShortComplex U V).g.f n (a, b) =
      mapChainSpace (inclSub U) (n + 1) a + mapChainSpace (inclSub V) (n + 1) b := rfl

/-- The Mayer–Vietoris sequence of order complexes is short exact when every chain lies in `U` or
in `V`. -/
theorem orderMVShortExact
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V)) :
    (orderMVShortComplex U V).ShortExact := by
  classical
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  apply ModuleCat.shortComplex_shortExact
  · rintro ⟨a, b⟩
    change (orderMVShortComplex U V).g.f n (a, b) = 0 ↔
      (a, b) ∈ Set.range ((orderMVShortComplex U V).f.f n)
    rw [orderMV_g_apply]
    constructor
    · intro hab
      have hz : mapChainSpace (inclSub U) (n + 1) a ∈
          LinearMap.range (mapChainSpace (inclSub (U ∩ V)) (n + 1)) := by
        rw [mem_range_mapChainSpace_inclSub]
        intro s hs x hx
        refine ⟨mem_range_mapChainSpace_inclSub.mp ⟨a, rfl⟩ s hs x hx, ?_⟩
        rw [eq_neg_of_add_eq_zero_left hab, ← map_neg] at hs
        exact mem_range_mapChainSpace_inclSub.mp ⟨-b, rfl⟩ s hs x hx
      obtain ⟨c, hc⟩ := hz
      refine ⟨c, ?_⟩
      rw [orderMV_f_apply]
      apply Prod.ext
      · apply mapChainSpace_injective (inclSub U)
        rw [← hc, ← inclInterLeft_trans U V, ← mapChainSpace_comp]
        rfl
      · change -mapChainSpace (inclInterRight U V) (n + 1) c = b
        rw [neg_eq_iff_eq_neg]
        apply mapChainSpace_injective (inclSub V)
        have h1 : mapChainSpace (inclSub V) (n + 1)
            (mapChainSpace (inclInterRight U V) (n + 1) c) =
            mapChainSpace (inclSub (U ∩ V)) (n + 1) c := by
          rw [← inclInterRight_trans U V, ← mapChainSpace_comp]
          rfl
        rw [h1, hc, map_neg]
        exact eq_neg_of_add_eq_zero_left hab
    · rintro ⟨c, hc⟩
      have hc' : (mapChainSpace (inclInterLeft U V) (n + 1) c,
          -mapChainSpace (inclInterRight U V) (n + 1) c) = (a, b) := hc
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hc'
      rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
        mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]
  · intro c c' h
    have h1 := congrArg Prod.fst h
    change ((orderMVShortComplex U V).f.f n c).1 = ((orderMVShortComplex U V).f.f n c').1 at h1
    rw [orderMV_f_apply, orderMV_f_apply] at h1
    exact mapChainSpace_injective _ _ h1
  · intro z
    change ∃ ab, (orderMVShortComplex U V).g.f n ab = z
    induction z using Finsupp.induction_linear with
    | zero => exact ⟨0, map_zero _⟩
    | add z z' hz hz' =>
      obtain ⟨ab, rfl⟩ := hz
      obtain ⟨ab', rfl⟩ := hz'
      exact ⟨ab + ab', map_add _ _ _⟩
    | single s r =>
      rcases hcov (n + 1) s with h | h
      · refine ⟨(Finsupp.single (s.restrict U h) r, 0), ?_⟩
        rw [orderMV_g_apply, map_zero, add_zero, mapChainSpace_single, Chain.map_restrict]
      · refine ⟨(0, Finsupp.single (s.restrict V h) r), ?_⟩
        rw [orderMV_g_apply, map_zero, zero_add, mapChainSpace_single, Chain.map_restrict]

/-! ### Comparing the two Mayer–Vietoris sequences -/

section Compare

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem compareChain_naturality {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (f : P ↪o Q) (hf : Continuous f) (n : ℕ) :
    compareChain Q n ∘ₗ mapChainSpace f (n + 1) =
      concreteMapChain ℚ ⟨f, hf⟩ n ∘ₗ compareChain P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
      compareChain_single, concreteMapChain_single, comp_simplex f hf]

theorem continuous_orderEmbedding {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (f : P ↪o Q) : Continuous f :=
  Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone

theorem range_simplex_subset {n : ℕ} (s : Chain P (n + 1)) :
    Set.range (simplex s) ⊆ s.carrier := by
  rintro _ ⟨t, rfl⟩
  exact s.vertex_mem _

/-- The simplex of a chain lying in `U` or in `V` is `{U, V}`-small. -/
theorem isSmallSimplex_simplex
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))
    {n : ℕ} (s : Chain P (n + 1)) : IsSmallSimplex U V (simplex s) :=
  (hcov (n + 1) s).imp (fun h ↦ (range_simplex_subset s).trans h)
    (fun h ↦ (range_simplex_subset s).trans h)

variable (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))

/-- In degree `n`, the comparison into `{U, V}`-small singular chains. -/
def smallCompareChain (n : ℕ) : ChainSpace P (n + 1) →ₗ[ℚ] SmallChain ℚ U V n :=
  Finsupp.lmapDomain ℚ ℚ fun s ↦ ⟨simplex s, isSmallSimplex_simplex U V hcov s⟩

theorem smallChainIncl_comp_smallCompareChain (n : ℕ) :
    smallChainIncl ℚ U V n ∘ₗ smallCompareChain U V hcov n = compareChain P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [smallChainIncl, smallCompareChain, LinearMap.coe_comp, Function.comp_apply,
      Finsupp.lsingle_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      compareChain_single]

/-- The comparison chain map into `{U, V}`-small singular chains. -/
def smallComparison : orderChainComplex P ⟶ smallSingularChainComplex ℚ U V :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (smallCompareChain U V hcov n)) fun n ↦ by
    rw [orderChainComplex_d, smallSingularChainComplex_d_succ]
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ smallChainIncl_injective ℚ U V n ?_)
    change smallChainIncl ℚ U V n (smallBoundary ℚ U V n (smallCompareChain U V hcov (n + 1) c)) =
      smallChainIncl ℚ U V n (smallCompareChain U V hcov n (boundary P (n + 1) c))
    rw [← LinearMap.comp_apply (smallChainIncl ℚ U V n), smallChainIncl_comp_smallBoundary,
      LinearMap.comp_apply, ← LinearMap.comp_apply (smallChainIncl ℚ U V (n + 1)),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply (smallChainIncl ℚ U V n),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply,
      concreteBoundary_comp_compareChain, LinearMap.comp_apply]

theorem smallComparison_comp_inclusion :
    smallComparison U V hcov ≫ smallChainInclusion ℚ U V = comparison P :=
  HomologicalComplex.hom_ext _ _ fun n ↦
    ModuleCat.hom_ext (smallChainIncl_comp_smallCompareChain U V hcov n)

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_f_apply (n : ℕ) (c : ConcreteChain ℚ ↥(U ∩ V) n) :
    (mayerVietorisShortComplex ℚ U V).f.f n c =
      (concreteMapChain ℚ (mvInclUVToU U V) n c, -concreteMapChain ℚ (mvInclUVToV U V) n c) := by
  apply Prod.ext
  · change concreteMapChain ℚ (mvInclUVToU U V) n c - 0 = _
    rw [sub_zero]
  · change 0 - concreteMapChain ℚ (mvInclUVToV U V) n c = _
    rw [zero_sub]

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_g_apply (n : ℕ) (a : ConcreteChain ℚ U n) (b : ConcreteChain ℚ V n) :
    (mayerVietorisShortComplex ℚ U V).g.f n (a, b) =
      smallMapFromU ℚ U V n a + smallMapFromV ℚ U V n b := rfl

/-- The comparison maps the Mayer–Vietoris sequence of order complexes to the singular one. -/
def mvComparison : orderMVShortComplex U V ⟶ mayerVietorisShortComplex ℚ U V where
  τ₁ := comparison ↥(U ∩ V)
  τ₂ := McCord.prodChainMap (comparison U) (comparison V)
  τ₃ := smallComparison U V hcov
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change (mayerVietorisShortComplex ℚ U V).f.f n (compareChain _ n c) =
      (McCord.prodChainMap (comparison U) (comparison V)).f n ((orderMVShortComplex U V).f.f n c)
    rw [orderMV_f_apply, singularMV_f_apply]
    refine Prod.ext ?_ ?_
    · exact congr($(compareChain_naturality (inclInterLeft U V)
        (continuous_orderEmbedding _) n) c).symm
    · change -_ = compareChain V n (-_)
      rw [map_neg]
      exact congr(-$(compareChain_naturality (inclInterRight U V)
        (continuous_orderEmbedding _) n) c).symm
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext ?_)
    rintro ⟨a, b⟩
    change (mayerVietorisShortComplex ℚ U V).g.f n (compareChain U n a, compareChain V n b) =
      smallCompareChain U V hcov n ((orderMVShortComplex U V).g.f n (a, b))
    rw [orderMV_g_apply, singularMV_g_apply, map_add]
    symm
    congr 1
    · change (smallCompareChain U V hcov n ∘ₗ mapChainSpace (inclSub U) (n + 1)) a =
        (smallMapFromU ℚ U V n ∘ₗ compareChain U n) a
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromU, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub U) continuous_subtypeVal s).symm
    · change (smallCompareChain U V hcov n ∘ₗ mapChainSpace (inclSub V) (n + 1)) b =
        (smallMapFromV ℚ U V n ∘ₗ compareChain V n) b
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromV, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub V) continuous_subtypeVal s).symm

include hcov in
/-- **Gluing.** If every chain lies in one of two open sets `U` and `V`, and the comparison is a
quasi-isomorphism for `U`, `V` and `U ∩ V`, then it is one for the whole space. -/
theorem quasiIso_comparison_of_cover (hU : IsOpen U) (hV : IsOpen V)
    (hu : QuasiIso (comparison U)) (hv : QuasiIso (comparison V))
    (huv : QuasiIso (comparison ↥(U ∩ V))) : QuasiIso (comparison P) := by
  have hUV : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases hcov 1 ⟨{x}, by simp, by simp⟩ with h | h
    · exact Or.inl (h x (Finset.mem_singleton_self x))
    · exact Or.inr (h x (Finset.mem_singleton_self x))
  have h3 : QuasiIso (smallComparison U V hcov) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃ (mvComparison U V hcov)
      (orderMVShortExact U V hcov) (mayerVietorisShortExact ℚ U V) huv
      (McCord.prodChainMap_quasiIso _ _)
  have hincl : QuasiIso (smallChainInclusion ℚ U V) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology ℚ hU hV hUV n)
  rw [← smallComparison_comp_inclusion U V hcov]
  infer_instance

end Compare

/-! ### Transport, the empty case and induction over upper sets -/

section Induction

theorem isIso_orderChainMap_of_orderIso {Q : Type u} [PartialOrder Q] (e : P ≃o Q) :
    IsIso (orderChainMap e.toOrderEmbedding) := by
  have h1 : e.toOrderEmbedding.trans e.symm.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.symm_apply_apply x
  have h2 : e.symm.toOrderEmbedding.trans e.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.apply_symm_apply x
  exact ⟨⟨orderChainMap e.symm.toOrderEmbedding,
    by rw [orderChainMap_comp, h1, orderChainMap_refl],
    by rw [orderChainMap_comp, h2, orderChainMap_refl]⟩⟩

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The comparison is a quasi-isomorphism for `P` if it is one for an order-isomorphic `Q`. -/
theorem quasiIso_comparison_of_orderIso {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (e : P ≃o Q) (h : QuasiIso (comparison Q)) :
    QuasiIso (comparison P) := by
  have hc : Continuous e.toOrderEmbedding := continuous_orderEmbedding _
  have hc' : Continuous e.symm.toOrderEmbedding := continuous_orderEmbedding _
  let he : P ≃ₜ Q := { e.toEquiv with continuous_toFun := hc, continuous_invFun := hc' }
  have hq : QuasiIso (concreteSingularChainMap ℚ ⟨e.toOrderEmbedding, hc⟩) :=
    McCord.quasiIso_concreteSingularChainMap_of_homotopyEquiv ℚ he.toHomotopyEquiv
  have := isIso_orderChainMap_of_orderIso e
  have : QuasiIso (comparison P ≫ concreteSingularChainMap ℚ ⟨e.toOrderEmbedding, hc⟩) := by
    rw [comparison_naturality e.toOrderEmbedding hc]
    infer_instance
  exact quasiIso_of_comp_right (comparison P) (concreteSingularChainMap ℚ ⟨_, hc⟩)

theorem exactAt_of_subsingleton {K : ChainComplex (ModuleCat.{u} ℚ) ℕ} (n : ℕ)
    (h : Subsingleton (K.X n)) : K.ExactAt n := by
  rw [HomologicalComplex.exactAt_iff, ShortComplex.moduleCat_exact_iff]
  intro x _
  exact ⟨0, h.elim _ _⟩

/-- The comparison is a quasi-isomorphism for the empty partial order. -/
theorem quasiIso_comparison_of_isEmpty [IsEmpty P] : QuasiIso (comparison P) := by
  rw [quasiIso_iff]
  intro n
  have h1 : Subsingleton ((orderChainComplex P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)⟩
  have h2 : Subsingleton ((concreteSingularChainComplex ℚ P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun σ ↦ isEmptyElim (σ default)⟩
  rw [quasiIsoAt_iff_exactAt _ _ (exactAt_of_subsingleton n h1)]
  exact exactAt_of_subsingleton n h2

/-- A subset `A` of `W`, seen inside `W`, is order-isomorphic to `A`. -/
def subtypeWithin {A W : Set P} (h : A ⊆ W) : ↥(Subtype.val ⁻¹' A : Set W) ≃o ↥A where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

variable [Finite P]

/-- The comparison is a quasi-isomorphism on every upper set. -/
theorem quasiIso_comparison_upperSet (W : Set P) (hW : IsUpperSet W) :
    QuasiIso (comparison W) := by
  classical
  induction W using (measure (Set.ncard : Set P → ℕ)).wf.induction with
  | h W ih =>
    by_cases hw : W.Nonempty
    · obtain ⟨a, ha⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ W) hw
      by_cases h_eq : W = Ici a
      · subst h_eq
        exact quasiIso_comparison_of_bot (a := ⟨a, le_rfl⟩) fun x ↦ x.property
      let B : Set P := W \ {a}
      have hB : IsUpperSet B := by
        intro x y hxy hx
        refine ⟨hW hxy hx.1, fun hy ↦ hx.2 ?_⟩
        have hy' : y = a := hy
        have hxa : x ≤ a := hy' ▸ hxy
        exact le_antisymm hxa (ha.2 hx.1 hxa)
      have hBW : B ⊆ W := sdiff_subset
      have hABW : Ici a ∩ B ⊆ W := inter_subset_right.trans hBW
      have hltB : B ⊂ W := ⟨hBW, fun h ↦ (h ha.1).2 rfl⟩
      have hltAB : Ici a ∩ B ⊂ W := (inter_subset_right : Ici a ∩ B ⊆ B).trans_ssubset hltB
      let A' : Set W := Subtype.val ⁻¹' Ici a
      let B' : Set W := Subtype.val ⁻¹' B
      have hA' : IsOpen A' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        ((IsUpperSet.Ici a).preimage (Subtype.mono_coe _))
      have hB' : IsOpen B' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        (hB.preimage (Subtype.mono_coe _))
      refine quasiIso_comparison_of_cover A' B' (fun k s ↦ ?_) hA' hB' ?_ ?_ ?_
      · by_cases has : (⟨a, ha.1⟩ : W) ∈ s.carrier
        · left
          intro x hx
          rcases s.isChain.total has hx with h | h
          · exact h
          · change a ≤ x.val
            exact le_of_eq (le_antisymm (show x.val ≤ a from h) (ha.2 x.property h)).symm
        · right
          intro x hx
          refine ⟨x.property, fun hxa ↦ has ?_⟩
          have : x = ⟨a, ha.1⟩ := Subtype.ext hxa
          rwa [← this]
      · exact quasiIso_comparison_of_bot (a := ⟨⟨a, ha.1⟩, le_rfl⟩) fun x ↦ x.property
      · exact quasiIso_comparison_of_orderIso (subtypeWithin (A := B) hBW)
          (ih B (ncard_lt_ncard hltB) hB)
      · exact quasiIso_comparison_of_orderIso (subtypeWithin (A := Ici a ∩ B) hABW)
          (ih (Ici a ∩ B) (ncard_lt_ncard hltAB) ((IsUpperSet.Ici a).inter hB))
    · have he : W = ∅ := not_nonempty_iff_eq_empty.mp hw
      subst he
      exact quasiIso_comparison_of_isEmpty

variable (P) in
/-- **The order complex computes singular homology.** For a finite partial order with the
upper-set topology, the comparison chain map from order chains to singular chains is a
quasi-isomorphism. -/
theorem quasiIso_comparison : QuasiIso (comparison P) :=
  quasiIso_comparison_of_orderIso OrderIso.Set.univ.symm
    (quasiIso_comparison_upperSet univ isUpperSet_univ)

variable (P) in
/-- The rational homology of the order complex of a finite partial order is the rational singular
homology of its upper-set topology. -/
def homologyIsoSingularHomology (n : ℕ) :
    (orderChainComplex P).homology n ≅ SingularHomology ℚ P n :=
  have := quasiIso_comparison P
  isoOfQuasiIsoAt (comparison P) n ≪≫ (singularHomologyIsoConcrete ℚ P n).symm

end Induction

end TopologyByExample.OrderHomology

end

end _Consolidated_009

-- Source: TopologyByExample.Slices.FiniteT0.HomologyBridge
section _Consolidated_010

/-!
# Rational acyclicity of a finite T₀ space and of its order complex

A finite T₀ space `X` carries the upper-set topology of its specialization order, so by
`TopologyByExample.OrderHomology.quasiIso_comparison` its rational singular homology is the
homology of the order complex of that order (`FiniteT0.orderComplexHomologyIso`). Hence `X` is
rationally acyclic (path connected with vanishing rational homology in positive degrees) exactly
when the augmented rational chain complex of the order complex is exact
(`FiniteT0.rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`). In degree `0` the
comparison is made directly: the order complex of a connected partial order is connected
(`OrderHomology.ker_boundary_zero_le_range`), and conversely.

With the Lefschetz fixed-point theorem for finite partial orders of Baclawski and Björner
(*Fixed points in partially ordered sets*, Adv. Math. 31 (1979), not checked against the source),
this gives the fixed-point property to every rationally acyclic finite T₀ space
(`FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace`). See also Barmak, *Algebraic Topology of
Finite Topological Spaces and Applications*, Lecture Notes in Math. 2032 (not checked against the
source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

universe u

namespace TopologyByExample.OrderHomology

open TopologyByExample.FiniteT0.Lefschetz

variable {P : Type u} [PartialOrder P]

/-- The chain consisting of one point. -/
def pointChain (x : P) : Chain P 1 := ⟨{x}, by simp, by simp⟩

theorem eq_pointChain (s : Chain P 1) : ∃ x, s = pointChain x := by
  obtain ⟨x, hx⟩ := Finset.card_eq_one.mp s.card_eq
  exact ⟨x, Chain.ext hx⟩

/-- The difference of the vertices at the two ends of an edge is a boundary. -/
theorem single_sub_single_mem_range {x y : P} (hxy : x ≤ y) :
    Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x) 1 ∈
      LinearMap.range (boundary P 1) := by
  classical
  rcases eq_or_lt_of_le hxy with rfl | hlt
  · rw [sub_self]
    exact zero_mem _
  have hne : x ≠ y := hlt.ne
  let e : Chain P 2 := ⟨{x, y}, by
    rw [Finset.coe_pair]
    exact IsChain.pair hxy, Finset.card_pair hne⟩
  refine ⟨Finsupp.single e 1, ?_⟩
  rw [boundary_single]
  change ∑ z ∈ ({x, y} : Finset P), sign {x, y} z • vec 1 (({x, y} : Finset P).erase z) = _
  rw [Finset.sum_pair hne, Finset.erase_insert (by simpa using hne),
    Finset.pair_comm, Finset.erase_insert (by simpa using hne.symm), Finset.pair_comm]
  have hx : sign ({x, y} : Finset P) x = 1 := by
    rw [sign_eq_rankIn]
    unfold rankIn
    rw [Finset.card_eq_zero.mpr]
    · rfl
    · refine Finset.filter_eq_empty_iff.mpr fun z hz hzx ↦ ?_
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact lt_irrefl _ hzx
      · rw [Finset.mem_singleton] at hz
        subst hz
        exact lt_asymm hlt hzx
  have hy : sign ({x, y} : Finset P) y = -1 := by
    rw [sign_eq_rankIn]
    unfold rankIn
    rw [Finset.card_eq_one.mpr ⟨x, ?_⟩]
    · simp only [pow_one]
    · ext z
      simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
      constructor
      · rintro ⟨rfl | rfl, h⟩
        · rfl
        · exact absurd h (lt_irrefl _)
      · rintro rfl
        exact ⟨Or.inl rfl, hlt⟩
  rw [hx, hy, one_smul, neg_one_smul, ← sub_eq_add_neg,
    show ({y} : Finset P) = (pointChain y).carrier from rfl, vec_eq_single,
    show ({x} : Finset P) = (pointChain x).carrier from rfl, vec_eq_single]

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- **The order complex of a connected partial order is connected**: every `0`-cycle of the
augmented order complex is a boundary. -/
theorem ker_boundary_zero_le_range [PreconnectedSpace P] :
    LinearMap.ker (boundary P 0) ≤ LinearMap.range (boundary P 1) := by
  intro z hz
  rcases isEmpty_or_nonempty P with hP | ⟨⟨x₀⟩⟩
  · have : z = 0 := Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)
    rw [this]
    exact zero_mem _
  let R := LinearMap.range (boundary P 1)
  let S : Set P := {y | Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x₀) 1 ∈ R}
  have hS : IsClopen S := by
    constructor
    · rw [Topology.IsUpperSet.isClosed_iff_isLower]
      intro y z hzy hy
      have := R.sub_mem hy (single_sub_single_mem_range hzy)
      rwa [sub_sub_sub_cancel_left] at this
    · rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
      intro y z hyz hy
      have := R.add_mem (single_sub_single_mem_range hyz) hy
      rwa [sub_add_sub_cancel] at this
  have hS' : S = univ :=
    (isClopen_iff.mp hS).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x₀, by simp [S]⟩)
  have key (w : ChainSpace P 1) :
      w - augmentation _ w • Finsupp.single (pointChain x₀) 1 ∈ R := by
    induction w using Finsupp.induction_linear with
    | zero => simp only [map_zero, zero_smul, sub_self, zero_mem]
    | add w w' hw hw' =>
      rw [map_add, add_smul, add_sub_add_comm]
      exact R.add_mem hw hw'
    | single s r =>
      obtain ⟨y, rfl⟩ := eq_pointChain s
      have hy : y ∈ S := hS' ▸ mem_univ y
      have := R.smul_mem r hy
      rw [augmentation_single]
      simpa only [smul_sub, Finsupp.smul_single_one] using this
  have haug : augmentation _ z = 0 := by
    rw [LinearMap.mem_ker, boundary_zero_apply] at hz
    exact (smul_eq_zero.mp hz).resolve_right (by simp)
  have := key z
  rwa [haug, zero_smul, sub_zero] at this


omit [TopologicalSpace P] [Topology.IsUpperSet P] in
theorem boundary_one_single (e : Chain P 2) :
    boundary P 1 (Finsupp.single e 1) =
      Finsupp.single (e.face 0) 1 - Finsupp.single (e.face 1) 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_two, sign_eq_rankIn, sign_eq_rankIn,
    Chain.rank_vertex, Chain.rank_vertex, show e.carrier.erase (e.vertex 0) = (e.face 0).carrier
    from rfl, show e.carrier.erase (e.vertex 1) = (e.face 1).carrier from rfl, vec_eq_single,
    vec_eq_single]
  simp only [Nat.reduceAdd, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, one_smul,
      Nat.mod_succ, pow_one, neg_smul, sub_eq_add_neg]

/-- **A partial order with connected order complex is connected**: if every reduced `0`-cycle of
the order complex is a boundary, the upper-set topology is preconnected. -/
theorem preconnectedSpace_of_ker_boundary_zero_le_range
    (h : LinearMap.ker (boundary P 0) ≤ LinearMap.range (boundary P 1)) : PreconnectedSpace P := by
  classical
  refine preconnectedSpace_iff_clopen.mpr fun A hA ↦ ?_
  by_contra hne
  push Not at hne
  obtain ⟨x₀, hx₀⟩ := hne.1
  obtain ⟨x₁, hx₁⟩ := (Set.ne_univ_iff_exists_notMem A).mp hne.2
  have hup : IsUpperSet A := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hA.2
  have hlow : IsLowerSet A := Topology.IsUpperSet.isClosed_iff_isLower.mp hA.1
  let augA : ChainSpace P 1 →ₗ[ℚ] ℚ :=
    Finsupp.linearCombination ℚ fun t ↦ if t.vertex 0 ∈ A then 1 else 0
  have hvertex (x : P) : (pointChain x).vertex 0 = x :=
    Finset.mem_singleton.mp ((pointChain x).vertex_mem 0)
  have hzero : augA ∘ₗ boundary P 1 = 0 := by
    refine Finsupp.lhom_ext' fun e ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply,
      boundary_one_single, map_sub, augA, Finsupp.linearCombination_single, one_smul,
      Chain.vertex_face, Function.comp_apply]
    have h01 : e.vertex ((0 : Fin 2).succAbove 0) = e.vertex 1 := rfl
    have h10 : e.vertex ((1 : Fin 2).succAbove 0) = e.vertex 0 := rfl
    rw [h01, h10, sub_eq_zero]
    have hle : e.vertex 0 ≤ e.vertex 1 := (e.vertex_strictMono (by decide)).le
    by_cases h0 : e.vertex 0 ∈ A
    · rw [ite_eq_left h0, ite_eq_left (hup hle h0)]
    · rw [ite_eq_right h0, ite_eq_right fun h1 ↦ h0 (hlow hle h1)]
  have hker : Finsupp.single (pointChain x₀) 1 - Finsupp.single (pointChain x₁) 1 ∈
      LinearMap.ker (boundary P 0) := by
    rw [LinearMap.mem_ker, map_sub, boundary_zero_single, boundary_zero_single, sub_self]
  obtain ⟨w, hw⟩ := h hker
  have := congr($hzero w)
  rw [LinearMap.comp_apply, hw, LinearMap.zero_apply, map_sub] at this
  simp only [augA, Finsupp.linearCombination_single, hvertex, one_smul, ite_eq_left hx₀,
    ite_eq_right hx₁, sub_zero, one_ne_zero] at this

end TopologyByExample.OrderHomology

namespace TopologyByExample.FiniteT0

open TopologyByExample.FiniteT0.Lefschetz OrderHomology

variable (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The rational homology of the order complex of the specialization order of a finite T₀ space
is its rational singular homology. -/
def orderComplexHomologyIso (n : ℕ) :
    (@orderChainComplex X (specializationOrder X)).homology n ≅ SingularHomology ℚ X n :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  homologyIsoSingularHomology X n

/-- **Rational acyclicity of a finite T₀ space is rational acyclicity of the order complex of its
specialization order.** -/
theorem specializationOrderComplexAcyclic_of_rationallyAcyclic [h : RationallyAcyclicSpace X] :
    SpecializationOrderComplexAcyclic X := by
  let := specializationOrder X
  have := isUpperSet_specializationOrder X
  have := quasiIso_comparison X
  have := h.pathConnected
  refine ⟨fun y ↦ ?_, ?_⟩
  · obtain ⟨x⟩ := PathConnectedSpace.nonempty (X := X)
    refine ⟨y default • Finsupp.single (pointChain x) 1, ?_⟩
    rw [map_smul, boundary_zero_single]
    refine Finsupp.ext fun s ↦ ?_
    rw [Subsingleton.elim s default]
    simp only [Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.single_eq_same]
  · rintro (_ | m)
    · exact ker_boundary_zero_le_range
    · have hex : (orderChainComplex X).ExactAt (m + 1) :=
        (quasiIsoAt_iff_exactAt' (comparison X) (m + 1)
          (exactAt_concreteSingularChainComplex (m + 1) (h.vanish (m + 1) (by omega)))).mp
          inferInstance
      rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff_ker_sub_range] at hex
      change LinearMap.ker ((orderChainComplex X).d (m + 1) m).hom ≤
        LinearMap.range ((orderChainComplex X).d (m + 2) (m + 1)).hom at hex
      rwa [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom,
        ModuleCat.hom_ofHom] at hex

/-- Conversely, a finite T₀ space whose specialization order has a rationally acyclic order
complex is rationally acyclic. -/
theorem rationallyAcyclicSpace_of_specializationOrderComplexAcyclic
    (h : SpecializationOrderComplexAcyclic X) : RationallyAcyclicSpace X := by
  let := specializationOrder X
  have := isUpperSet_specializationOrder X
  have := quasiIso_comparison X
  have h' : OrderComplexAcyclic X := h
  have : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff] at hX
    obtain ⟨w, hw⟩ := h'.surjective_boundary_zero (Finsupp.single default 1)
    rw [show w = 0 from Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0), map_zero] at hw
    have := congr($hw default)
    simp only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.single_eq_same, zero_ne_one] at this
  have : PreconnectedSpace X := preconnectedSpace_of_ker_boundary_zero_le_range (h'.ker_le_range 0)
  have : PathPreconnectedSpace X := pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have hL : (concreteSingularChainComplex ℚ X).ExactAt (m + 1) :=
    (quasiIsoAt_iff_exactAt (comparison X) (m + 1) (exactAt_orderChainComplex_succ h' m)).mp
      inferInstance
  rw [HomologicalComplex.exactAt_iff_isZero_homology] at hL
  exact ModuleCat.subsingleton_of_isZero (hL.of_iso (singularHomologyIsoConcrete ℚ X (m + 1)))

/-- **A finite T₀ space is rationally acyclic exactly when the order complex of its
specialization order is.** -/
theorem rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic :
    RationallyAcyclicSpace X ↔ SpecializationOrderComplexAcyclic X :=
  ⟨fun _ ↦ specializationOrderComplexAcyclic_of_rationallyAcyclic X,
    rationallyAcyclicSpace_of_specializationOrderComplexAcyclic X⟩

/-- **Rationally acyclic finite T₀ spaces have the fixed-point property.** -/
theorem fixedPointProperty_of_rationallyAcyclicSpace [RationallyAcyclicSpace X] :
    FixedPointProperty X :=
  fixedPointProperty_of_specializationOrderComplexAcyclic X
    (specializationOrderComplexAcyclic_of_rationallyAcyclic X)

assert_standard_axioms TopologyByExample.OrderHomology.quasiIso_comparison
assert_standard_axioms orderComplexHomologyIso
assert_standard_axioms rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic
assert_standard_axioms fixedPointProperty_of_rationallyAcyclicSpace

end TopologyByExample.FiniteT0

end

end _Consolidated_010

-- Source: TopologyByExample.Slices.FiniteT0.McCord
section _Consolidated_011

/-!
# McCord's comparison map for finite partial orders

The order complex is represented by nonnegative barycentric coordinates with
chain support and total mass one. For the upper-set topology, the comparison
map sends each point to its greatest supported vertex. The inverse image of a
principal upper set is contracted by normalizing its mass on that set and then
moving linearly to the principal vertex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.McCord

universe u

variable {α : Type u} [PartialOrder α] [Fintype α]

/-- The realization of the order complex using barycentric coordinates in the
product Euclidean topology. -/
@[expose] def Realization (α : Type u) [PartialOrder α] [Fintype α] :=
  { w : α → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a }

instance : TopologicalSpace (Realization α) :=
  inferInstanceAs (TopologicalSpace {w : α → ℝ //
    (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
      ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a})

/-- The geometric order realization is a compact subspace of the coordinate cube. -/
theorem compactSpace_realization : CompactSpace (Realization α) := by
  classical
  let S : Set (α → ℝ) := {w | (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a}
  suffices h : IsCompact S from isCompact_iff_compactSpace.mp h
  have hclosed : IsClosed S := by
    have h₁ : IsClosed {w : α → ℝ | ∀ a, 0 ≤ w a} := by
      rw [show {w : α → ℝ | ∀ a, 0 ≤ w a} = ⋂ a, {w | 0 ≤ w a} by ext; simp]
      exact isClosed_iInter fun a ↦ isClosed_le continuous_const (continuous_apply a)
    have h₂ : IsClosed {w : α → ℝ | (∑ a, w a) = 1} :=
      isClosed_eq (continuous_finsetSum _ fun a _ ↦ continuous_apply a) continuous_const
    have h₃ : IsClosed {w : α → ℝ |
        ∀ a b, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} := by
      rw [show {w : α → ℝ | ∀ a b, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} =
        ⋂ a, ⋂ b, {w | 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} by ext; simp]
      refine isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ ?_
      by_cases hab : a ≤ b ∨ b ≤ a
      · simp only [hab, implies_true, ofPred_true, isClosed_univ]
      · have ha : IsOpen {w : α → ℝ | 0 < w a} :=
          isOpen_lt continuous_const (continuous_apply a)
        have hb : IsOpen {w : α → ℝ | 0 < w b} :=
          isOpen_lt continuous_const (continuous_apply b)
        rw [show {w : α → ℝ | 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a} =
          ({w | 0 < w a} ∩ {w | 0 < w b})ᶜ by
            ext w
            simp only [mem_ofPred_eq, hab, mem_compl_iff, mem_inter_iff]
            tauto]
        exact (ha.inter hb).isClosed_compl
    exact h₁.inter (h₂.inter h₃)
  apply (isCompact_Icc (a := (0 : α → ℝ)) (b := (1 : α → ℝ))).of_isClosed_subset hclosed
  intro w hw
  exact ⟨hw.1, fun a ↦ calc
    w a ≤ ∑ b, w b := Finset.single_le_sum (fun b _ ↦ hw.1 b) (Finset.mem_univ a)
    _ = 1 := hw.2.1⟩

namespace Realization

/-- The barycentric weight of a vertex. -/
@[expose] def weight (w : Realization α) (a : α) : ℝ := w.val a

theorem weight_nonneg (w : Realization α) (a : α) : 0 ≤ w.weight a :=
  w.property.1 a

theorem sum_weight (w : Realization α) : ∑ a, w.weight a = 1 :=
  w.property.2.1

theorem weight_comparable (w : Realization α) {a b : α}
    (ha : 0 < w.weight a) (hb : 0 < w.weight b) : a ≤ b ∨ b ≤ a :=
  w.property.2.2 ha hb

@[fun_prop]
theorem continuous_weight (a : α) : Continuous (fun w : Realization α ↦ w.weight a) :=
  (continuous_apply a).comp continuous_subtypeVal

/-- Every point has at least one positive coordinate. -/
theorem exists_pos_weight (w : Realization α) : ∃ a, 0 < w.weight a := by
  classical
  by_contra! h
  have hzero (a : α) : w.weight a = 0 := le_antisymm (h a) (w.weight_nonneg a)
  have hsum := w.sum_weight
  simp only [hzero, Finset.sum_const_zero, zero_ne_one] at hsum

/-- Every barycentric point has a greatest supported vertex. -/
theorem exists_greatest_vertex (w : Realization α) :
    ∃ a, 0 < w.weight a ∧ ∀ b, 0 < w.weight b → b ≤ a := by
  obtain ⟨a, ha⟩ := w.exists_pos_weight
  obtain ⟨b, _, hb⟩ := Finite.exists_le_maximal (p := fun c ↦ 0 < w.weight c) ha
  refine ⟨b, hb.1, fun c hc ↦ ?_⟩
  exact (w.weight_comparable hc hb.1).elim id (hb.2 hc)

/-- The largest vertex of the support of a barycentric point. -/
def greatestVertex (w : Realization α) : α := w.exists_greatest_vertex.choose

theorem weight_greatestVertex_pos (w : Realization α) :
    0 < w.weight w.greatestVertex :=
  w.exists_greatest_vertex.choose_spec.1

theorem le_greatestVertex (w : Realization α) {a : α} (ha : 0 < w.weight a) :
    a ≤ w.greatestVertex :=
  w.exists_greatest_vertex.choose_spec.2 a ha

/-- For an upper set, the greatest vertex lies in that set exactly when the
support meets it. -/
theorem greatestVertex_mem_iff (w : Realization α) {s : Set α} (hs : IsUpperSet s) :
    w.greatestVertex ∈ s ↔ ∃ a ∈ s, 0 < w.weight a :=
  ⟨fun h ↦ ⟨_, h, w.weight_greatestVertex_pos⟩,
    fun ⟨_, ha, hp⟩ ↦ hs (w.le_greatestVertex hp) ha⟩

/-- McCord's comparison map to the finite partial order with the upper-set topology. -/
@[expose] def comparison : C(Realization α, WithUpperSet α) where
  toFun w := WithUpperSet.toUpperSet w.greatestVertex
  continuous_toFun := by
    rw [continuous_def]
    intro s hs
    have heq : (fun w : Realization α ↦ WithUpperSet.toUpperSet w.greatestVertex) ⁻¹' s =
        ⋃ a : WithUpperSet.toUpperSet ⁻¹' s, {w | 0 < w.weight a.val} := by
      ext w
      change w.greatestVertex ∈ WithUpperSet.toUpperSet ⁻¹' s ↔ _
      rw [w.greatestVertex_mem_iff
        (WithUpperSet.isUpperSet_toUpperSet_preimage.mpr hs), Set.mem_iUnion]
      exact ⟨fun ⟨a, ha, hp⟩ ↦ ⟨⟨a, ha⟩, hp⟩, fun ⟨a, hp⟩ ↦ ⟨a, a.property, hp⟩⟩
    rw [heq]
    exact isOpen_iUnion fun a ↦ isOpen_lt continuous_const (continuous_weight a.val)

/-- The vertex at a given point has all barycentric mass there. -/
def vertex (a : α) : Realization α := by
  classical
  refine ⟨fun b ↦ if b = a then 1 else 0, ?_, ?_, ?_⟩
  · intro b
    by_cases h : b = a <;> simp [h]
  · simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
  · intro b c hb hc
    have hb' : b = a := by by_contra h; simp only [h, ↓reduceIte, lt_self_iff_false] at hb
    have hc' : c = a := by by_contra h; simp only [h, ↓reduceIte, lt_self_iff_false] at hc
    subst b
    subst c
    exact Or.inl le_rfl

@[simp]
theorem vertex_weight (a b : α) [DecidableEq α] :
    (vertex a).weight b = if b = a then 1 else 0 := by
  by_cases h : b = a
  · subst b
    simp only [weight, vertex, ↓reduceIte]
  · simp only [weight, vertex, h, ↓reduceIte]

@[simp]
theorem comparison_vertex (a : α) : comparison (vertex a) = WithUpperSet.toUpperSet a := by
  classical
  have ha := (vertex a).weight_greatestVertex_pos
  rw [vertex_weight] at ha
  have h : (vertex a).greatestVertex = a := by
    by_contra h
    simp only [h, ↓reduceIte, lt_self_iff_false] at ha
  exact congrArg WithUpperSet.toUpperSet h

/-- The comparison map hits every vertex of the finite space. -/
theorem comparison_surjective : Function.Surjective (comparison (α := α)) :=
  fun a ↦ ⟨vertex (WithUpperSet.ofUpperSet a), by simp⟩


/-- The inverse image of an upper set under the comparison. -/
abbrev OpenFiber (s : Set α) := {w : Realization α // w.greatestVertex ∈ s}

private noncomputable def onSet (s : Set α) (w : Realization α) (a : α) : ℝ := by
  classical
  exact if a ∈ s then w.weight a else 0

private theorem onSet_nonneg (s : Set α) (w : Realization α) (a : α) :
    0 ≤ onSet s w a := by
  classical
  by_cases ha : a ∈ s <;> simp [onSet, ha, w.weight_nonneg]

private theorem continuous_onSet (s : Set α) (a : α) :
    Continuous (fun w : Realization α ↦ onSet s w a) := by
  classical
  by_cases ha : a ∈ s
  · simpa only [onSet, ha, ↓reduceIte] using continuous_weight a
  · simpa [onSet, ha] using (continuous_const (y := (0 : ℝ)) :
      Continuous (fun _ : Realization α ↦ (0 : ℝ)))

private noncomputable def mass (s : Set α) (w : Realization α) : ℝ :=
  ∑ a, onSet s w a

private theorem mass_pos {s : Set α} (w : OpenFiber s) : 0 < mass s w.val := by
  classical
  have h : 0 < onSet s w.val w.val.greatestVertex := by
    simpa only [onSet, w.property, ↓reduceIte] using w.val.weight_greatestVertex_pos
  apply h.trans_le
  apply Finset.single_le_sum (fun a _ ↦ onSet_nonneg s w.val a) (Finset.mem_univ _)

private theorem continuous_mass (s : Set α) : Continuous (mass s : Realization α → ℝ) :=
  continuous_finsetSum _ fun a _ ↦ continuous_onSet s a

private theorem continuous_iff_weight {X : Type*} [TopologicalSpace X]
    {f : X → Realization α} : Continuous f ↔ ∀ a, Continuous (fun x ↦ (f x).weight a) := by
  let S : Set (α → ℝ) := {w | (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a}
  let g : X → S := f
  change Continuous g ↔ ∀ a, Continuous (fun x ↦ (g x).val a)
  exact (IsInducing.subtypeVal (t := S)).continuous_iff.trans
    (continuous_pi_iff (f := Subtype.val ∘ g))

private noncomputable def normalize {s : Set α} (w : OpenFiber s) : Realization α :=
  ⟨fun a ↦ onSet s w.val a / mass s w.val,
    fun a ↦ div_nonneg (onSet_nonneg s w.val a) (mass_pos w).le,
    by rw [← Finset.sum_div]; exact div_self (mass_pos w).ne',
    by
      intro a b ha hb
      have hpos (c : α) (hc : 0 < onSet s w.val c / mass s w.val) :
          0 < w.val.weight c := by
        classical
        by_cases hm : c ∈ s
        · simpa only [onSet, ite_eq_left hm, div_pos_iff_of_pos_right (mass_pos w)] using hc
        · simp only [onSet, hm, ↓reduceIte, zero_div, lt_self_iff_false] at hc
      exact w.val.weight_comparable (hpos a ha) (hpos b hb)⟩

private theorem normalize_support {s : Set α} (w : OpenFiber s) {a : α}
    (ha : 0 < (normalize w).weight a) : a ∈ s ∧ 0 < w.val.weight a := by
  classical
  change 0 < onSet s w.val a / mass s w.val at ha
  by_cases hm : a ∈ s
  · refine ⟨hm, ?_⟩
    simpa only [onSet, ite_eq_left hm, div_pos_iff_of_pos_right (mass_pos w)] using ha
  · simp only [onSet, hm, ↓reduceIte, zero_div, lt_self_iff_false] at ha

private theorem continuous_normalize (s : Set α) :
    Continuous (normalize : OpenFiber s → Realization α) := by
  rw [continuous_iff_weight]
  intro a
  exact ((continuous_onSet s a).comp continuous_subtypeVal).div
    ((continuous_mass s).comp continuous_subtypeVal) (fun w ↦ (mass_pos w).ne')

private noncomputable def normalizeFiber {s : Set α} (w : OpenFiber s) : OpenFiber s :=
  ⟨normalize w, (normalize_support w (normalize w).weight_greatestVertex_pos).1⟩

private theorem continuous_normalizeFiber (s : Set α) :
    Continuous (normalizeFiber : OpenFiber s → OpenFiber s) :=
  (continuous_normalize s).subtype_mk _

private def JointChain (w z : Realization α) : Prop :=
  ∀ ⦃a b⦄, 0 < w.weight a → 0 < z.weight b → a ≤ b ∨ b ≤ a

private theorem mix_pos_support (t : I) (w z : Realization α) {a : α}
    (ha : 0 < (1 - (t : ℝ)) * w.weight a + t * z.weight a) :
    0 < w.weight a ∨ 0 < z.weight a := by
  by_contra! hn
  have hw : w.weight a = 0 := le_antisymm hn.1 (w.weight_nonneg a)
  have hz : z.weight a = 0 := le_antisymm hn.2 (z.weight_nonneg a)
  simp only [hw, mul_zero, hz, add_zero, lt_self_iff_false] at ha

private noncomputable def mix (t : I) (w z : Realization α) (h : JointChain w z) :
    Realization α :=
  ⟨fun a ↦ (1 - (t : ℝ)) * w.weight a + t * z.weight a,
    fun a ↦ add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (w.weight_nonneg a))
      (mul_nonneg t.property.1 (z.weight_nonneg a)),
    by simp only [Finset.sum_add_distrib, ← Finset.mul_sum, w.sum_weight, z.sum_weight,
      mul_one, sub_add_cancel],
    by
      intro a b ha hb
      rcases mix_pos_support t w z ha with ha | ha <;>
        rcases mix_pos_support t w z hb with hb | hb
      · exact w.weight_comparable ha hb
      · exact h ha hb
      · exact (h hb ha).symm
      · exact z.weight_comparable ha hb⟩

private theorem mix_zero (w z : Realization α) (h : JointChain w z) : mix 0 w z h = w := by
  apply Subtype.ext
  funext a
  change (1 - ((0 : I) : ℝ)) * w.weight a + ((0 : I) : ℝ) * z.weight a = w.weight a
  simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]

private theorem mix_one (w z : Realization α) (h : JointChain w z) : mix 1 w z h = z := by
  apply Subtype.ext
  funext a
  change (1 - ((1 : I) : ℝ)) * w.weight a + ((1 : I) : ℝ) * z.weight a = z.weight a
  simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]

private theorem continuous_mix {X : Type*} [TopologicalSpace X]
    {t : X → I} {w z : X → Realization α} (ht : Continuous t)
    (hw : Continuous w) (hz : Continuous z) (h : ∀ x, JointChain (w x) (z x)) :
    Continuous (fun x ↦ mix (t x) (w x) (z x) (h x)) := by
  rw [continuous_iff_weight]
  intro a
  change Continuous (fun x ↦ (1 - (t x : ℝ)) * (w x).weight a + t x * (z x).weight a)
  have ht' : Continuous (fun x ↦ (t x : ℝ)) := continuous_subtypeVal.comp ht
  exact ((continuous_const.sub ht').mul ((continuous_weight a).comp hw)).add
    (ht'.mul ((continuous_weight a).comp hz))

private theorem mix_mem_fiber {s : Set α} (hs : IsUpperSet s) (t : I)
    (w z : OpenFiber s) (h : JointChain w.val z.val) :
    (mix t w.val z.val h).greatestVertex ∈ s := by
  by_cases ht : t = 1
  · subst t
    rw [mix_one]
    exact z.property
  · rw [(mix t w.val z.val h).greatestVertex_mem_iff hs]
    refine ⟨w.val.greatestVertex, w.property, ?_⟩
    have ht' : (t : ℝ) < 1 :=
      lt_of_le_of_ne t.property.2 (fun heq ↦ ht (Subtype.ext heq))
    exact add_pos_of_pos_of_nonneg
      (mul_pos (sub_pos.mpr ht') w.val.weight_greatestVertex_pos)
      (mul_nonneg t.property.1 (z.val.weight_nonneg _))

private noncomputable def interpolateFiber {X : Type*} [TopologicalSpace X]
    {s : Set α} (hs : IsUpperSet s) (f g : C(X, OpenFiber s))
    (h : ∀ x, JointChain (f x).val (g x).val) : f.Homotopy g where
  toFun tx := ⟨mix tx.1 (f tx.2).val (g tx.2).val (h tx.2),
    mix_mem_fiber hs tx.1 (f tx.2) (g tx.2) (h tx.2)⟩
  continuous_toFun :=
    (continuous_mix continuous_fst
      ((continuous_subtypeVal.comp f.continuous).comp continuous_snd)
      ((continuous_subtypeVal.comp g.continuous).comp continuous_snd)
      (fun tx ↦ h tx.2)).subtype_mk _
  map_zero_left x := Subtype.ext (mix_zero (f x).val (g x).val (h x))
  map_one_left x := Subtype.ext (mix_one (f x).val (g x).val (h x))

/-- The inverse image of every principal open set under McCord's comparison
map is contractible. -/
theorem contractibleSpace_openFiber_Ici (a : α) : ContractibleSpace (OpenFiber (Ici a)) := by
  classical
  let b : OpenFiber (Ici a) := ⟨vertex a, by
    have h := comparison_vertex a
    change WithUpperSet.toUpperSet (vertex a).greatestVertex = WithUpperSet.toUpperSet a at h
    have heq : (vertex a).greatestVertex = a := congrArg WithUpperSet.ofUpperSet h
    rw [heq]
    exact le_rfl⟩
  let n : C(OpenFiber (Ici a), OpenFiber (Ici a)) :=
    ⟨normalizeFiber, continuous_normalizeFiber _⟩
  have h₁ : (ContinuousMap.id _).Homotopic n :=
    ⟨interpolateFiber (IsUpperSet.Ici (a := a)) _ _ (fun w _ _ ha hb ↦
      w.val.weight_comparable ha (normalize_support w hb).2)⟩
  have h₂ : n.Homotopic (ContinuousMap.const _ b) := by
    refine ⟨interpolateFiber (IsUpperSet.Ici (a := a)) _ _ (fun w c d hc hd ↦ ?_)⟩
    change 0 < (vertex a).weight d at hd
    rw [vertex_weight] at hd
    have hd' : d = a := by
      by_contra h
      simp only [h, ↓reduceIte, lt_self_iff_false] at hd
    subst d
    exact Or.inr (normalize_support w hc).1
  exact (contractible_iff_id_nullhomotopic _).2 ⟨b, h₁.trans h₂⟩


private theorem vertex_weight_pos_iff (a b : α) :
    0 < (vertex a).weight b ↔ b = a := by
  classical
  rw [vertex_weight]
  by_cases h : b = a <;> simp [h]

private theorem joined_of_jointChain (w z : Realization α) (h : JointChain w z) :
    Joined w z :=
  ⟨{ toFun := fun t ↦ mix t w z h
     continuous_toFun := continuous_mix continuous_id continuous_const continuous_const fun _ ↦ h
     source' := mix_zero _ _ _
     target' := mix_one _ _ _ }⟩

/-- A point lies in the same path component as its greatest supported vertex. -/
theorem joined_vertex_greatestVertex (w : Realization α) :
    Joined w (vertex w.greatestVertex) :=
  joined_of_jointChain _ _ fun _ _ ha hb ↦
    Or.inl ((vertex_weight_pos_iff _ _).mp hb ▸ w.le_greatestVertex ha)

/-- Comparable vertices are joined by an edge in the order complex. -/
theorem joined_vertex_vertex_of_le {a b : α} (h : a ≤ b) : Joined (vertex a) (vertex b) := by
  apply joined_of_jointChain
  intro c d hc hd
  rw [(vertex_weight_pos_iff _ _).mp hc, (vertex_weight_pos_iff _ _).mp hd]
  exact Or.inl h

omit [Fintype α] in
private theorem eqvGen_le_of_joined {a b : α}
    (h : Joined (WithUpperSet.toUpperSet a) (WithUpperSet.toUpperSet b)) :
    Relation.EqvGen (fun a b : α ↦ a ≤ b) a b := by
  let s : Set (WithUpperSet α) := {x | Relation.EqvGen (fun a b : α ↦ a ≤ b) a
    (WithUpperSet.ofUpperSet x)}
  have hs : IsOpen s := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    (fun _ _ hxy hx ↦ .trans _ _ _ hx (.rel _ _ hxy))
  have hc : IsOpen sᶜ := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    (fun _ _ hxy hx hy ↦ hx (.trans _ _ _ hy (.symm _ _ (.rel _ _ hxy))))
  obtain ⟨p⟩ := h
  have hp : IsClopen (p ⁻¹' s) :=
    ⟨(isOpen_compl_iff.mp hc).preimage p.continuous, hs.preimage p.continuous⟩
  have h0 : (0 : I) ∈ p ⁻¹' s := by
    change p 0 ∈ s
    rw [p.source]
    exact .refl a
  have h1 : (1 : I) ∈ p ⁻¹' s := by rw [hp.eq_univ ⟨0, h0⟩]; trivial
  change p 1 ∈ s at h1
  rwa [p.target] at h1

private theorem joined_vertices_of_eqvGen {a b : α}
    (h : Relation.EqvGen (fun a b : α ↦ a ≤ b) a b) : Joined (vertex a) (vertex b) := by
  induction h with
  | rel _ _ h => exact joined_vertex_vertex_of_le h
  | refl _ => exact Joined.refl _
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ hp hq => exact hp.trans hq

/-- The McCord map reflects and preserves which points are joined by paths. -/
theorem joined_iff_comparison_joined (w z : Realization α) :
    Joined w z ↔ Joined (comparison w) (comparison z) := by
  refine ⟨fun h ↦ h.map comparison.continuous, fun h ↦ ?_⟩
  have hverts := joined_vertices_of_eqvGen (eqvGen_le_of_joined h)
  exact w.joined_vertex_greatestVertex.trans (hverts.trans z.joined_vertex_greatestVertex.symm)

private noncomputable def comparisonZerothHomotopy :
    ZerothHomotopy (Realization α) → ZerothHomotopy (WithUpperSet α) :=
  ZerothHomotopy.lift (ZerothHomotopy.mk ∘ comparison) fun {_ _} p ↦
    ZerothHomotopy.sound (Path.map p comparison.continuous)

/-- The McCord map induces a bijection between path components. -/
noncomputable def zerothHomotopyEquiv :
    ZerothHomotopy (Realization α) ≃ ZerothHomotopy (WithUpperSet α) :=
  Equiv.ofBijective comparisonZerothHomotopy (by
    constructor
    · intro x y h
      induction x using ZerothHomotopy.rec with
      | mk w =>
        induction y using ZerothHomotopy.rec with
        | mk z =>
          apply Quotient.sound
          exact (joined_iff_comparison_joined w z).mpr (@Quotient.exact _ (pathSetoid _) _ _ h)
    · intro z
      induction z using ZerothHomotopy.rec with
      | mk a =>
        obtain ⟨w, hw⟩ := comparison_surjective a
        exact ⟨ZerothHomotopy.mk w, congrArg ZerothHomotopy.mk hw⟩)

@[simp]
theorem zerothHomotopyEquiv_mk (w : Realization α) :
    zerothHomotopyEquiv (ZerothHomotopy.mk w) = ZerothHomotopy.mk (comparison w) := by
  change comparisonZerothHomotopy (ZerothHomotopy.mk w) = _
  rw [comparisonZerothHomotopy, ZerothHomotopy.lift_mk]
  rfl

open CategoryTheory CategoryTheory.Limits AlgebraicTopology in
/-- The order complex and the finite space have isomorphic zeroth singular homology. -/
noncomputable def singularHomologyZeroIso {C : Type*} [Category C] [HasCoproducts.{u} C]
    [Preadditive C] [CategoryWithHomology C] (R : C) :
    ((singularHomologyFunctor C 0).obj R).obj (TopCat.of (Realization α)) ≅
    ((singularHomologyFunctor C 0).obj R).obj (TopCat.of (WithUpperSet α)) :=
  (TopCat.of (Realization α)).singularHomology₀Iso R ≪≫
    (sigmaConst.obj R).mapIso zerothHomotopyEquiv.toIso ≪≫
    ((TopCat.of (WithUpperSet α)).singularHomology₀Iso R).symm

/-- McCord's comparison map induces a quasi-isomorphism on concrete singular chains. -/
theorem comparison_quasiIso (R : Type) [CommRing R] :
    QuasiIso (concreteSingularChainMap R (comparison (α := α))) := by
  let : PartialOrder (WithUpperSet α) := ‹PartialOrder α›
  let : Finite (WithUpperSet α) := Finite.of_equiv α WithUpperSet.toUpperSet
  refine quasiIso_of_principalOpen R comparison (fun a ↦ ?_)
  let : ContractibleSpace (comparison (α := α) ⁻¹' Ici a : Set (Realization α)) :=
    contractibleSpace_openFiber_Ici (WithUpperSet.ofUpperSet a)
  let : ContractibleSpace (Ici a) := FinitePoset.contractibleSpace_Ici a
  exact quasiIso_concreteSingularChainMap_of_contractible R _

/-- McCord's comparison map induces an isomorphism on singular homology in every degree. -/
theorem isIso_singularHomologyMap_comparison (R : Type) [CommRing R] (n : ℕ) :
    CategoryTheory.IsIso (singularHomologyMap R (comparison (α := α)) n) :=
  (quasiIso_concreteSingularChainMap_iff R _).mp (comparison_quasiIso R) n

assert_standard_axioms comparison_quasiIso
assert_standard_axioms isIso_singularHomologyMap_comparison

end Realization

end TopologyByExample.McCord

namespace TopologyByExample.FiniteT0

open CategoryTheory

/-- The geometric realization of the specialization order of a finite T₀ space. -/
abbrev OrderRealization (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X] :=
  @McCord.Realization X (specializationOrder X) (Fintype.ofFinite X)

/-- The order realization of a path-connected finite space is path-connected. -/
theorem orderRealization_pathConnected (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X]
    [PathConnectedSpace X] : PathConnectedSpace (OrderRealization X) := by
  let : PartialOrder X := specializationOrder X
  let : Fintype X := Fintype.ofFinite X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)
  let : PathConnectedSpace (WithUpperSet X) :=
    e.symm.surjective.pathConnectedSpace e.symm.continuous
  let w := McCord.Realization.vertex (Classical.choice (inferInstance : Nonempty X))
  exact pathConnectedSpace_iff_zerothHomotopy.mpr
    ⟨⟨ZerothHomotopy.mk w⟩, McCord.Realization.zerothHomotopyEquiv.subsingleton⟩

/-- The order realization and the original finite T₀ topology have isomorphic
singular homology with any commutative ring of coefficients. -/
noncomputable def singularHomologyOrderRealizationEquiv (X : Type*)
    [TopologicalSpace X] [Finite X] [T0Space X] (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (OrderRealization X) n ≃ₗ[R] SingularHomology R X n := by
  let : PartialOrder X := specializationOrder X
  let : Fintype X := Fintype.ofFinite X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let f := McCord.Realization.comparison (α := X)
  let : IsIso (singularHomologyMap R f n) :=
    McCord.Realization.isIso_singularHomologyMap_comparison R n
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)
  exact (asIso (singularHomologyMap R f n)).toLinearEquiv.trans
    (homotopyEquivSingularHomologyEquiv R e.toHomotopyEquiv n)

assert_standard_axioms singularHomologyOrderRealizationEquiv

end TopologyByExample.FiniteT0

end

end _Consolidated_011
