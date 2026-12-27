/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Gather

/-!
# A packed relational image in a constant number of mask operations

Repeat the domain mask in blocks, then intersect with predecessor
masks for the target relation. Adding a block of low ones sets a
sentinel bit for every nonempty intersection. Gather those bits
to form a safe upper bound on the relational image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Arc

theorem blk_eq (n A i : ℕ) : blk n A i = A / 2 ^ (i * n) % 2 ^ n := by
  change (A >>> (i * n)) &&& (2 ^ n - 1) = _
  rw [Nat.and_two_pow_sub_one_eq_mod, Nat.shiftRight_eq_div_pow]

theorem blk_and (n A B i : ℕ) : blk n (A &&& B) i = blk n A i &&& blk n B i := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [testBit_blk, Nat.testBit_and]
  cases decide (j < n) <;> simp

theorem blk_copy {n i d : ℕ} (hi : i < n) (hd : d < 2 ^ n) : blk n (ones n * d) i = d := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [testBit_blk]
  by_cases hj : j < n
  · rw [testBit_mul_block hd hj _ _ (fun _ h ↦ mod_eq_zero_of_testBit_ones h),
      testBit_ones_mul hi, decide_eq_true hj, Bool.true_and, Bool.true_and]
  rw [decide_eq_false hj, Bool.false_and,
    Nat.testBit_lt_two_pow (hd.trans_le (Nat.pow_le_pow_right Nat.zero_lt_two (by omega)))]

private theorem blk_add (n i A B : ℕ) :
    ∃ c ≤ 1, blk n (A + B) i = (blk n A i + blk n B i + c) % 2 ^ n := by
  rw [blk_eq, blk_eq, blk_eq, Nat.add_div (Nat.two_pow_pos (i * n))]
  generalize 2 ^ (i * n) = p
  refine ⟨if p ≤ A % p + B % p then 1 else 0, by split <;> omega, ?_⟩
  exact ((show A / p ≡ A / p % 2 ^ n [MOD 2 ^ n] from (Nat.mod_mod _ _).symm).add
    (show B / p ≡ B / p % 2 ^ n [MOD 2 ^ n] from (Nat.mod_mod _ _).symm)).add_right _

theorem sentinel {m i A B : ℕ} (ha : 0 < blk (m + 2) A i)
    (ha' : blk (m + 2) A i < 2 ^ m) (hb : blk (m + 2) B i = full (m + 1)) :
    (A + B).testBit (i * (m + 2) + (m + 1)) = true := by
  obtain ⟨c, hc, he⟩ := blk_add (m + 2) i A B
  rw [hb] at he
  let u := blk (m + 2) A i + full (m + 1) + c
  have hl : 2 ^ (m + 1) ≤ u := by
    change 2 ^ (m + 1) ≤ _ + (2 ^ (m + 1) - 1) + c
    omega
  have hu : u < 2 ^ (m + 2) := by
    change blk (m + 2) A i + (2 ^ (m + 1) - 1) + c < 2 ^ (m + 2)
    rw [pow_succ _ (m + 1), pow_succ _ m]
    omega
  rw [Nat.mod_eq_of_lt hu] at he
  have h := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt hl hu
  rw [← he, testBit_blk, decide_eq_true (by omega : m + 1 < m + 2), Bool.true_and] at h
  exact h

/-- Propagate a mask through a relation given by blocks of predecessor masks. -/
def image (m T d : ℕ) : ℕ :=
  let u := ones (Nat.add m 2)
  let b := Nat.mul u (full (Nat.add m 1))
  gather m (Nat.shiftRight (Nat.add (Nat.land T (Nat.mul u d)) b) (Nat.add m 1)) m

theorem image_bit {m T d x y : ℕ} (hd : d < 2 ^ m) (hy : y < m)
    (hx : d.testBit x = true) (he : (blk (m + 2) T y).testBit x = true) :
    (image m T d).testBit y = true := by
  let u := ones (m + 2)
  change (gather m (((T &&& (u * d)) + u * full (m + 1)) >>> (m + 1)) m).testBit y = _
  rw [(gather_spec m _ le_rfl).2 _ hy, Nat.testBit_shiftRight, add_comm (m + 1)]
  refine sentinel ?_ ?_ ?_
  · rw [blk_and, blk_copy (by omega) (hd.trans_le
      (Nat.pow_le_pow_right Nat.zero_lt_two (by omega)))]
    exact (Nat.two_pow_pos x).trans_le (Nat.ge_two_pow_of_testBit
      (by rw [Nat.testBit_and, he, hx, Bool.true_and]))
  · rw [blk_and, blk_copy (by omega) (hd.trans_le
      (Nat.pow_le_pow_right Nat.zero_lt_two (by omega)))]
    exact Nat.and_le_right.trans_lt hd
  exact blk_copy (by omega) ((full_lt _).trans_le
    (Nat.pow_le_pow_right Nat.zero_lt_two (by omega)))

end Arc

end TopologyByExample.FinitePoset.MapSearch
