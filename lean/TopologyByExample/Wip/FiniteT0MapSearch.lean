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
a point `x` whose domain is a single point `v` restricts the domain of every other point `y`
to the points other than `v` related to `v` as `y` is related to `x`. The points above (below)
some point of a domain are read from a table of unions of blocks, one entry for each byte of
the domain (`chunkTable`, `close`), so no bit of the domain is scanned on its own.

A certificate is a list of tokens, read in preorder as a search tree:

* `0`: propagation has emptied some domain;
* `1 j`: propagation has reached the single map number `j` of the list `accepted`, given by its
  list of images;
* `2 x v`: split into the states with the domain of `x` cut down to `v`, and with `v` removed.

`Problem.run_sound` proves once that a checked certificate covers every admissible map in the
starting state: it is one of the accepted maps. The certificates themselves are produced by
`tools/finite_t0_certificates.py`, which runs the same propagation.

## Main definitions and results

* `TopologyByExample.FinitePoset.MapSearch.Problem.run`: the checker.
* `TopologyByExample.FinitePoset.MapSearch.Problem.run_sound`: its soundness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

/-! ### Unions of blocks

The union of the blocks `v` of a number `B` over the bits `v` of a mask `s` is read from a table
of the unions over each byte of `s`, computed once for each `B`; a union then costs one lookup
for each byte of `s`. -/

/-- The union of the blocks `base + j` of `B` over the bits `j < k` of `c`. -/
def orScan (n B base c : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => Nat.lor (orScan n B base c k) (cond (bit c k) (blk n B (Nat.add base k)) 0)

theorem testBit_orScan {n B base c b : ℕ} :
    ∀ k, (orScan n B base c k).testBit b = true ↔
      ∃ j < k, c.testBit j = true ∧ (blk n B (base + j)).testBit b = true
  | 0 => by simp [orScan]
  | k + 1 => by
    change (orScan n B base c k ||| cond (bit c k) (blk n B (base + k)) 0).testBit b = true ↔ _
    rw [Nat.testBit_or, Bool.or_eq_true, testBit_orScan k, bit_eq]
    constructor
    · rintro (⟨j, hj, h⟩ | h)
      · exact ⟨j, Nat.lt_succ_of_lt hj, h⟩
      · cases hc : c.testBit k
        · rw [hc] at h
          simp at h
        · rw [hc] at h
          exact ⟨k, Nat.lt_succ_self k, hc, h⟩
    · rintro ⟨j, hj, hcj, h⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
      · exact Or.inl ⟨j, hj, hcj, h⟩
      · right
        rw [hcj]
        exact h

/-- The number of bytes of an `n`-bit mask. -/
def chunks (n : ℕ) : ℕ := Nat.div (Nat.add n 7) 8

/-- The union table of `B`: block `256 q + c` is the union of the blocks `8 q + j` of `B` over
the bits `j` of the byte `c`. -/
def chunkTable (n B : ℕ) : ℕ :=
  buildState n (fun i ↦ orScan n B (Nat.mul 8 (Nat.div i 256)) (Nat.mod i 256) 8)
    (Nat.mul (chunks n) 256)

theorem testBit_chunkTable {n B q c b : ℕ} (hq : q < chunks n) (hc : c < 256) :
    (blk n (chunkTable n B) (q * 256 + c)).testBit b = true ↔
      ∃ j < 8, c.testBit j = true ∧ (blk n B (8 * q + j)).testBit b = true := by
  unfold chunkTable
  rw [testBit_blk_buildState]
  have hi : q * 256 + c < chunks n * 256 := by
    have : (q + 1) * 256 ≤ chunks n * 256 := Nat.mul_le_mul_right 256 hq
    rw [Nat.succ_mul] at this
    omega
  have hdiv : (q * 256 + c) / 256 = q := by omega
  have hmod : (q * 256 + c) % 256 = c := by omega
  change (decide (b < n) && decide (q * 256 + c < chunks n * 256) &&
    (orScan n B (8 * ((q * 256 + c) / 256)) ((q * 256 + c) % 256) 8).testBit b) = true ↔ _
  rw [hdiv, hmod, decide_eq_true hi, Bool.and_true, Bool.and_eq_true, testBit_orScan,
    decide_eq_true_eq]
  constructor
  · exact fun h ↦ h.2
  · intro h
    refine ⟨?_, h⟩
    obtain ⟨j, -, -, hb⟩ := h
    exact lt_of_testBit_blk hb

/-- The union of the blocks `8 q + v` of `B` over the bits `v` of `s`, read from the table `T`
of `B`, one byte at a time; all `n` bits if more than `k` bytes remain. -/
def closeChunks (n T : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, s => cond (Nat.beq s 0) 0 (full n)
  | k + 1, q, s => cond (Nat.beq s 0) 0
      (Nat.lor (blk n T (Nat.add (Nat.mul q 256) (Nat.mod s 256)))
        (closeChunks n T k (Nat.succ q) (Nat.div s 256)))

theorem ne_zero_of_testBit {s v : ℕ} (h : s.testBit v = true) : s ≠ 0 := by
  rintro rfl
  rw [Nat.zero_testBit] at h
  exact absurd h (by decide)

theorem beq_zero_eq_false {s : ℕ} (h : s ≠ 0) : Nat.beq s 0 = false :=
  Bool.eq_false_iff.mpr fun h' ↦ h (Nat.eq_of_beq_eq_true h')

/-- Every block of `B` over a bit of `s` lies in the union. -/
theorem testBit_closeChunks {n B : ℕ} :
    ∀ (k q s v b : ℕ), q + k ≤ chunks n → s.testBit v = true →
      (blk n B (8 * q + v)).testBit b = true →
      (closeChunks n (chunkTable n B) k q s).testBit b = true
  | 0, q, s, v, b, _, hv, hb => by
    unfold closeChunks
    rw [beq_zero_eq_false (ne_zero_of_testBit hv), Bool.cond_false, testBit_full,
      decide_eq_true (lt_of_testBit_blk hb)]
  | k + 1, q, s, v, b, hk, hv, hb => by
    unfold closeChunks
    rw [beq_zero_eq_false (ne_zero_of_testBit hv), Bool.cond_false]
    change (blk n (chunkTable n B) (q * 256 + s % 256) |||
      closeChunks n (chunkTable n B) k (q + 1) (s / 256)).testBit b = true
    rw [Nat.testBit_or, Bool.or_eq_true]
    by_cases h8 : v < 8
    · left
      rw [testBit_chunkTable (by omega) (Nat.mod_lt _ (by decide))]
      refine ⟨v, h8, ?_, hb⟩
      rw [show (256 : ℕ) = 2 ^ 8 from rfl, Nat.testBit_mod_two_pow, decide_eq_true h8, hv]
      rfl
    · right
      refine testBit_closeChunks k (q + 1) _ (v - 8) b (by omega) ?_ ?_
      · rw [show (256 : ℕ) = 2 ^ 8 from rfl, Nat.testBit_div_two_pow, Nat.sub_add_cancel
          (by omega), hv]
      · rwa [show 8 * (q + 1) + (v - 8) = 8 * q + v by omega]

/-- Every bit of the union comes from a block of `B` over a bit of `s`, when `s` has at most
`k` bytes. -/
theorem exists_of_testBit_closeChunks {n B : ℕ} :
    ∀ (k q s b : ℕ), q + k ≤ chunks n → s < 2 ^ (8 * k) →
      (closeChunks n (chunkTable n B) k q s).testBit b = true →
      ∃ v, s.testBit v = true ∧ (blk n B (8 * q + v)).testBit b = true
  | 0, q, s, b, _, hs, h => by
    have : s = 0 := by simpa using hs
    subst this
    simp [closeChunks] at h
  | k + 1, q, s, b, hk, hs, h => by
    unfold closeChunks at h
    cases h0 : Nat.beq s 0
    · rw [h0, Bool.cond_false] at h
      change (blk n (chunkTable n B) (q * 256 + s % 256) |||
        closeChunks n (chunkTable n B) k (q + 1) (s / 256)).testBit b = true at h
      rw [Nat.testBit_or, Bool.or_eq_true] at h
      rcases h with h | h
      · rw [testBit_chunkTable (by omega) (Nat.mod_lt _ (by decide))] at h
        obtain ⟨j, hj, hcj, hb⟩ := h
        refine ⟨j, ?_, hb⟩
        rw [show (256 : ℕ) = 2 ^ 8 from rfl, Nat.testBit_mod_two_pow] at hcj
        simpa [hj] using hcj
      · obtain ⟨v, hv, hb⟩ := exists_of_testBit_closeChunks k (q + 1) (s / 256) b (by omega)
          (by
            rw [Nat.div_lt_iff_lt_mul (by decide)]
            calc s < 2 ^ (8 * (k + 1)) := hs
              _ = 2 ^ (8 * k) * 256 := by rw [Nat.mul_succ, Nat.pow_add]) h
        refine ⟨v + 8, ?_, ?_⟩
        · rwa [show (256 : ℕ) = 2 ^ 8 from rfl, Nat.testBit_div_two_pow] at hv
        · rwa [show 8 * q + (v + 8) = 8 * (q + 1) + v by omega]
    · rw [h0, Bool.cond_true, Nat.zero_testBit] at h
      exact absurd h (by decide)

/-- The union of the blocks of `B` over the bits of `s`, given the table `T` of `B`. -/
def close (n T s : ℕ) : ℕ := closeChunks n T (chunks n) 0 s

theorem testBit_close {n B s v b : ℕ} (hv : s.testBit v = true)
    (hb : (blk n B v).testBit b = true) : (close n (chunkTable n B) s).testBit b = true :=
  testBit_closeChunks _ 0 s v b (by omega) hv (by rwa [Nat.mul_zero, Nat.zero_add])

theorem exists_of_testBit_close {n B s b : ℕ} (hs : s < 2 ^ n)
    (h : (close n (chunkTable n B) s).testBit b = true) :
    ∃ v, s.testBit v = true ∧ (blk n B v).testBit b = true := by
  have hn : n ≤ 8 * chunks n := by
    change n ≤ 8 * ((n + 7) / 8)
    omega
  obtain ⟨v, hv, hb⟩ := exists_of_testBit_closeChunks _ 0 s b (by omega)
    (hs.trans_le (Nat.pow_le_pow_right Nat.zero_lt_two hn)) h
  exact ⟨v, hv, by rwa [Nat.mul_zero, Nat.zero_add] at hb⟩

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

/-- The single-point state of the map sending `i` to entry `i` of `g`. -/
def encodeMap (n : ℕ) (g : List ℕ) : ℕ := buildState n (fun i ↦ Nat.shiftLeft 1 (getL g i)) n

theorem eq_of_sat_encodeMap {n : ℕ} {g : List ℕ} {f : ℕ → ℕ} (h : Sat n (encodeMap n g) f)
    {i : ℕ} (hi : i < n) : f i = getL g i := by
  have := h i hi
  rw [encodeMap, testBit_blk_buildState, Bool.and_eq_true, Bool.and_eq_true] at this
  have h' := this.2
  change (1 <<< _).testBit _ = true at h'
  rw [Nat.one_shiftLeft, Nat.testBit_two_pow, decide_eq_true_eq] at h'
  exact h'.symm

/-! ### The checker -/

/-- The data of a search. -/
structure Problem where
  /-- The number of points. -/
  n : ℕ
  /-- Bit `i` of block `j` is set exactly when `i ≤ j`. -/
  downs : ℕ
  /-- Bit `j` of block `i` is set exactly when `i ≤ j` (checked). -/
  ups : ℕ
  /-- Pairs `(x, y)` with `x ≤ y` to propagate along (normally the covering pairs). -/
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

/-- The union table of the blocks of `ups`. -/
def upTable : ℕ := chunkTable P.n P.ups

/-- The union table of the blocks of `downs`. -/
def downTable : ℕ := chunkTable P.n P.downs

/-- Narrow the domain of `e.1` to the points below the domain of `e.2`. -/
def edgeStepDown (S : ℕ) (e : ℕ × ℕ) : ℕ :=
  andBlk P.n S e.1 (close P.n P.downTable (blk P.n S e.2))

/-- Narrow along one pair `x ≤ y`. -/
def edgeStep (S : ℕ) (e : ℕ × ℕ) : ℕ :=
  cond (bit (blk P.n P.downs e.2) e.1)
    (P.edgeStepDown (andBlk P.n S e.2 (close P.n P.upTable (blk P.n S e.1))) e)
    S

/-- Narrow the domain `d` of a point `y` given that a point `x` has the single image `v`, where
`s` is the bit of `v`, `U` and `L` the points above and below `v`, and `le`, `ge` record whether
`x ≤ y` and `y ≤ x`. -/
def strictNarrow (d s U L : ℕ) (le ge : Bool) : ℕ :=
  diff (cond ge (Nat.land (cond le (Nat.land d U) d) L) (cond le (Nat.land d U) d))
    (cond (le || ge) s (Nat.lor s (Nat.lor U L)))

/-- Strict narrowing from the point `x` of the blocks `y < k`. -/
def strictRow (x s U L : ℕ) : ℕ → ℕ → ℕ
  | 0, S => S
  | y + 1, S => strictRow x s U L y (cond (Nat.beq y x) S
      (setBlk P.n S y (strictNarrow (blk P.n S y) s U L (bit (blk P.n P.downs y) x)
        (bit (blk P.n P.downs x) y))))

/-- Whether `s` has exactly one bit. -/
def isSingle (s : ℕ) : Bool := !Nat.beq s 0 && Nat.beq (Nat.land s (Nat.sub s 1)) 0

/-- Strict narrowing from the point `x`, if its domain is a single point. -/
def strictAt (S x : ℕ) : ℕ :=
  cond (isSingle (blk P.n S x))
    (P.strictRow x (blk P.n S x) (close P.n P.upTable (blk P.n S x))
      (close P.n P.downTable (blk P.n S x)) P.n S)
    S

/-- Strict narrowing from the points `k - 1, k - 2, …, 0`, in turn. -/
def strictAll : ℕ → ℕ → ℕ
  | 0, S => S
  | x + 1, S => strictAll x (P.strictAt S x)

/-- One sweep of propagation. -/
def sweep (S : ℕ) : ℕ :=
  cond P.strict (P.strictAll P.n (P.edges.foldl P.edgeStep S)) (P.edges.foldl P.edgeStep S)

/-- Sweep until nothing changes, at most `k` times. -/
def propagate : ℕ → ℕ → ℕ
  | 0, S => S
  | k + 1, S => cond (Nat.beq (P.sweep S) S) S (propagate k (P.sweep S))

/-- Check a certificate from the state `S`, returning the unread tokens. The first argument
bounds the depth of the tree. -/
def check : ℕ → ℕ → List ℕ → Option (List ℕ)
  | 0, _, _ => none
  | _ + 1, _, [] => none
  | k + 1, S, t :: rest =>
    cond (Nat.beq t 0) (cond (hasZero P.n (P.propagate P.fuel S) P.n) (some rest) none) <|
    cond (Nat.beq t 1)
      (match rest with
        | j :: rest' =>
          match getMap P.accepted j with
          | some g => cond (Nat.beq (P.propagate P.fuel S) (encodeMap P.n g)) (some rest') none
          | none => none
        | [] => none) <|
    cond (Nat.beq t 2)
      (match rest with
        | x :: v :: rest' =>
          match check k (andBlk P.n (P.propagate P.fuel S) x (Nat.shiftLeft 1 v)) rest' with
          | some r => check k (diffBlk P.n (P.propagate P.fuel S) x (Nat.shiftLeft 1 v)) r
          | none => none
        | _ => none)
      none

/-- Whether bit `j` of block `i` of `ups` is bit `i` of block `j` of `downs`, for all points. -/
def upsValid : Bool :=
  natAll (fun v ↦ natAll (fun w ↦ !xor (bit (blk P.n P.ups v) w) (bit (blk P.n P.downs w) v)) P.n)
    P.n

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
  have := natAll_sound (natAll_sound hups v hv) w hw
  rw [bit_eq, bit_eq] at this
  revert this
  cases (blk P.n P.ups v).testBit w <;> cases (blk P.n P.downs w).testBit v <;> simp

theorem testBit_strictNarrow {d s U L b : ℕ} {le ge : Bool} (hd : d.testBit b = true)
    (hU : le = true → U.testBit b = true) (hL : ge = true → L.testBit b = true)
    (hs : s.testBit b = false)
    (hn : le = false → ge = false → U.testBit b = false ∧ L.testBit b = false) :
    (strictNarrow d s U L le ge).testBit b = true := by
  unfold strictNarrow
  rw [testBit_diff]
  cases le <;> cases ge
  · obtain ⟨h₁, h₂⟩ := hn rfl rfl
    change d.testBit b && !(s ||| (U ||| L)).testBit b = true
    rw [Nat.testBit_or, Nat.testBit_or, hd, hs, h₁, h₂]
    rfl
  · change (d &&& L).testBit b && !s.testBit b = true
    rw [Nat.testBit_and, hd, hL rfl, hs]
    rfl
  · change (d &&& U).testBit b && !s.testBit b = true
    rw [Nat.testBit_and, hd, hU rfl, hs]
    rfl
  · change ((d &&& U) &&& L).testBit b && !s.testBit b = true
    rw [Nat.testBit_and, Nat.testBit_and, hd, hU rfl, hL rfl, hs]
    rfl

section Sound

variable {f : ℕ → ℕ} (hwf : P.downs < 2 ^ (P.n * P.n)) (hups : P.upsValid = true)
  (hf : P.Admissible f)
include hwf hups hf

theorem sat_edgeStep {S : ℕ} (hS : Sat P.n S f) (e : ℕ × ℕ) : Sat P.n (P.edgeStep S e) f := by
  unfold edgeStep
  cases hb : bit (blk P.n P.downs e.2) e.1
  · exact hS
  rw [Bool.cond_true]
  have hxy : P.Rel e.1 e.2 := by rw [Rel, ← bit_eq]; exact hb
  obtain ⟨hx, hy⟩ := rel_lt hwf hxy
  have hfxy := hf.mono _ _ hxy
  obtain ⟨hfx, hfy⟩ := rel_lt hwf hfxy
  unfold edgeStepDown
  have h₁ : Sat P.n (andBlk P.n S e.2 (close P.n P.upTable (blk P.n S e.1))) f :=
    sat_andBlk hS fun _ ↦ testBit_close (hS _ hx) (by rw [ups_spec hups hfx hfy]; exact hfxy)
  exact sat_andBlk h₁ fun _ ↦ testBit_close (h₁ _ hy) hfxy

theorem sat_foldl_edgeStep : ∀ (l : List (ℕ × ℕ)) {S : ℕ}, Sat P.n S f →
    Sat P.n (l.foldl P.edgeStep S) f
  | [], _, hS => hS
  | e :: l, _, hS => sat_foldl_edgeStep l (sat_edgeStep hwf hups hf hS e)

omit hwf in
theorem sat_strictRow (hs : P.strict = true) {x s : ℕ} (hx : x < P.n) (hs₀ : s < 2 ^ P.n)
    (hsx : s.testBit (f x) = true) (hsing : ∀ w, s.testBit w = true → w = f x) :
    ∀ (k : ℕ) {S : ℕ}, Sat P.n S f →
      Sat P.n (P.strictRow x s (close P.n P.upTable s) (close P.n P.downTable s) k S) f
  | 0, _, hS => hS
  | y + 1, S, hS => by
    unfold strictRow
    apply sat_strictRow hs hx hs₀ hsx hsing y
    cases hyx : Nat.beq y x
    · rw [Bool.cond_false]
      have hyx' : y ≠ x := fun h ↦ by rw [h, Nat.beq_refl] at hyx; exact absurd hyx (by decide)
      refine sat_setBlk hS (Nat.lt_pow_two_of_testBit _ fun i hi ↦ ?_) fun hy ↦ ?_
      · unfold strictNarrow
        rw [testBit_diff, Nat.testBit_lt_two_pow (?_ : _ < 2 ^ i), Bool.false_and]
        refine Nat.lt_of_le_of_lt (?_ : _ ≤ blk P.n S y) ((blk_lt _ _ _).trans_le
          (Nat.pow_le_pow_right Nat.zero_lt_two hi))
        cases bit (blk P.n P.downs y) x <;> cases bit (blk P.n P.downs x) y
        · exact le_rfl
        · exact Nat.and_le_left
        · exact Nat.and_le_left
        · exact Nat.and_le_left.trans Nat.and_le_left
      have hfx := hf.lt x hx
      have hfy := hf.lt y hy
      apply testBit_strictNarrow (hS y hy)
      · intro h
        rw [bit_eq] at h
        exact testBit_close hsx (by rw [ups_spec hups hfx hfy]; exact hf.mono x y h)
      · intro h
        rw [bit_eq] at h
        exact testBit_close hsx (hf.mono y x h)
      · rw [Bool.eq_false_iff]
        intro h
        exact hyx' (hf.inj hs y x hy hx (hsing _ h))
      · intro hle hge
        rw [bit_eq] at hle hge
        constructor
        · rw [Bool.eq_false_iff]
          intro h
          obtain ⟨w, hw, hwb⟩ := exists_of_testBit_close hs₀ h
          rw [hsing w hw, ups_spec hups hfx hfy] at hwb
          rw [hf.reflect hs x y hx hy hwb] at hle
          exact absurd hle (by decide)
        · rw [Bool.eq_false_iff]
          intro h
          obtain ⟨w, hw, hwb⟩ := exists_of_testBit_close hs₀ h
          rw [hsing w hw] at hwb
          rw [hf.reflect hs y x hy hx hwb] at hge
          exact absurd hge (by decide)
    · rw [Bool.cond_true]
      exact hS

omit hwf in
theorem sat_strictAt (hs : P.strict = true) {S x : ℕ} (hx : x < P.n) (hS : Sat P.n S f) :
    Sat P.n (P.strictAt S x) f := by
  unfold strictAt
  cases h : isSingle (blk P.n S x)
  · exact hS
  rw [Bool.cond_true]
  unfold isSingle at h
  rw [Bool.and_eq_true, Nat.beq_eq] at h
  have hsing (w : ℕ) (hw : (blk P.n S x).testBit w = true) : w = f x :=
    eq_of_land_pred_eq_zero h.2 hw (hS x hx)
  exact sat_strictRow hups hf hs hx (blk_lt _ _ _) (hS x hx) hsing P.n hS

omit hwf in
theorem sat_strictAll (hs : P.strict = true) :
    ∀ (k : ℕ) {S : ℕ}, k ≤ P.n → Sat P.n S f → Sat P.n (P.strictAll k S) f
  | 0, _, _, hS => hS
  | k + 1, _, hk, hS => sat_strictAll hs k (by omega) (sat_strictAt hups hf hs (by omega) hS)

theorem sat_sweep {S : ℕ} (hS : Sat P.n S f) : Sat P.n (P.sweep S) f := by
  unfold sweep
  cases hs : P.strict
  · exact sat_foldl_edgeStep hwf hups hf _ hS
  · exact sat_strictAll hups hf hs _ le_rfl (sat_foldl_edgeStep hwf hups hf _ hS)

theorem sat_propagate : ∀ (k : ℕ) {S : ℕ}, Sat P.n S f → Sat P.n (P.propagate k S) f
  | 0, _, hS => hS
  | k + 1, S, hS => by
    unfold propagate
    cases Nat.beq (P.sweep S) S
    · exact sat_propagate k (sat_sweep hwf hups hf hS)
    · exact hS

/-- A checked certificate covers every admissible map in its starting state. -/
theorem check_sound : ∀ (k S : ℕ) (tokens rest : List ℕ), P.check k S tokens = some rest →
    Sat P.n S f → ∃ g ∈ P.accepted, Sat P.n (encodeMap P.n g) f
  | 0, _, _, _, h, _ => by simp [check] at h
  | _ + 1, _, [], _, h, _ => by simp [check] at h
  | k + 1, S, t :: rest, rest₀, h, hS => by
    have hE := sat_propagate hwf hups hf P.fuel hS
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
          cases hl : P.check k (andBlk P.n (P.propagate P.fuel S) x (Nat.shiftLeft 1 v)) rest'
          · rw [hl] at h
            exact absurd h (by simp)
          rw [hl] at h
          by_cases hfx : f x = v
          · exact check_sound k _ _ _ hl (sat_andBlk hE fun _ ↦ by
              change (1 <<< v).testBit (f x) = true
              rw [Nat.one_shiftLeft, Nat.testBit_two_pow, hfx, decide_eq_true rfl])
          · exact check_sound k _ _ _ h (sat_diffBlk hE fun _ ↦ by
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
        cases hG : Nat.beq (P.propagate P.fuel S) (encodeMap P.n g)
        · rw [hG, Bool.cond_false] at h
          exact absurd h (by simp)
        refine ⟨g, mem_of_getMap hg, ?_⟩
        rw [← Nat.eq_of_beq_eq_true hG]
        exact hE
      | [], h => exact absurd h (by simp)
    · rw [ht0, Bool.cond_true] at h
      rw [not_sat_of_hasZero hE le_rfl, Bool.cond_false] at h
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
