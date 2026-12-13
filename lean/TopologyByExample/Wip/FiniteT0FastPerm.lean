/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.WitnessCode

/-!
# Checking an order automorphism by columns

Write the order matrix twice, once in its original row order and once with row
`j` taken from `g j`. The map preserves and reflects the order precisely when
each column `i` of the first matrix equals column `g i` of the second matrix.
For monotonicity alone, inclusion of columns suffices.
A shift and a mask extract an entire column in the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Pack the low `n` bits of each row into successive blocks. -/
def packRows (n : ℕ) : List ℕ → ℕ
  | [] => 0
  | x :: xs => x % 2 ^ n ||| (packRows n xs <<< n)

theorem packRows_bit {n i j : ℕ} {xs : List ℕ} (hi : i < n) (hj : j < xs.length) :
    (packRows n xs).testBit (i + j * n) = xs[j].testBit i := by
  induction xs generalizing j with
  | nil => simp at hj
  | cons x xs ih =>
    rw [packRows, Nat.testBit_or, Nat.testBit_mod_two_pow, Nat.testBit_shiftLeft]
    cases j with
    | zero => simp [hi, hi.not_ge]
    | succ j =>
      have hj' : j < xs.length := Nat.lt_of_succ_lt_succ hj
      rw [Nat.succ_mul, ← Nat.add_assoc]
      have h : n ≤ i + j * n + n := by omega
      simp [h, h.not_gt, ih hj']

/-- Compare the original and relabelled order matrices one column at a time. -/
def columnsOK (c : Code) (g : List ℕ) (reflect : Bool) : Bool :=
  let a := packRows c.n c.rows
  let b := packRows c.n (g.map c.row)
  let mask := packRows c.n (List.replicate c.n 1)
  allIdx (fun i v ↦
    let x := (a >>> i) &&& mask
    let y := (b >>> v) &&& mask
    Nat.beq x (if reflect then y else x &&& y)) g 0

variable {c : Code} {g : List ℕ}

private theorem columns_sound {r : Bool} (hg : c.isMapList g = true)
    (hc : c.columnsOK g r = true) :
    c.monotoneList g = true ∧ (r = true → c.reflectsList g = true) := by
  simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
  have he (j : ℕ) (hj : j < c.rows.length) (i : ℕ) (hi : i < g.length) :
      bit c.rows[j] i = ((r || bit c.rows[j] i) && bit (c.row (g.getD j 0)) g[i]) := by
    have hi' : i < c.n := hg.1 ▸ hi
    have hv := Nat.blt_eq.mp (allIdx_eq_true.mp hg.2 i hi)
    have hm : j < (List.replicate c.n 1).length := by simpa using (show j < c.n from hj)
    have hb : j < (g.map c.row).length := by
      rw [List.length_map, hg.1]
      exact hj
    have eq := Nat.eq_of_beq_eq_true (allIdx_eq_true.mp hc i hi)
    have eq' := congrArg (fun m : ℕ ↦ m.testBit (j * c.n)) eq
    have mask : (packRows c.n (List.replicate c.n 1)).testBit (j * c.n) = true := by
      simpa using packRows_bit (show 0 < c.n by omega) hm
    rw [bit_eq_testBit, bit_eq_testBit, List.getD_eq_getElem _ _ (show j < g.length by
      rw [hg.1]; exact hj)]
    cases r <;> simpa only [Bool.false_eq_true, ↓reduceIte, Bool.true_or, Bool.false_or,
      Bool.true_and, Nat.testBit_and, mask, Bool.and_true, Nat.testBit_shiftRight, Nat.zero_add,
      packRows_bit hi' hj, packRows_bit hv hb, List.getElem_map] using eq'
  constructor
  · apply allIdx_eq_true.mpr
    intro j hj
    apply allIdx_eq_true.mpr
    intro i hi
    rw [Nat.zero_add, Nat.zero_add, he j hj i hi]
    cases bit (c.row (g.getD j 0)) g[i] <;> simp
  · rintro rfl
    apply allIdx_eq_true.mpr
    intro j hj
    apply allIdx_eq_true.mpr
    intro i hi
    rw [Nat.zero_add, Nat.zero_add, he j hj i hi]
    simp

theorem columnsOK_sound (hg : c.isMapList g = true) (hc : c.columnsOK g true = true) :
    c.monotoneList g = true ∧ c.reflectsList g = true :=
  ⟨(columns_sound hg hc).1, (columns_sound hg hc).2 rfl⟩

theorem not_orderFixedPointProperty_of_columns (hg : c.isMapList g = true)
    (hc : c.columnsOK g false = true) (hf : freeList g = true) :
    ¬ OrderFixedPointProperty c.Space :=
  not_orderFixedPointProperty_of_lists hg (columns_sound hg hc).1 hf

theorem not_orderRigid_of_columns (hg : c.isMapList g = true) (hc : c.columnsOK g true = true)
    (hm : movesList g = true) : ¬ OrderRigid c.Space :=
  not_orderRigid_of_lists hg (columnsOK_sound hg hc).1 (columnsOK_sound hg hc).2 hm

theorem not_orderAutomorphismFixedPointProperty_of_columns (hg : c.isMapList g = true)
    (hc : c.columnsOK g true = true) (hf : freeList g = true) :
    ¬ OrderAutomorphismFixedPointProperty c.Space :=
  not_orderAutomorphismFixedPointProperty_of_lists hg
    (columnsOK_sound hg hc).1 (columnsOK_sound hg hc).2 hf

theorem not_orderAutomorphismsCommute_of_columns {k : List ℕ}
    (hg : c.isMapList g = true) (hc : c.columnsOK g true = true)
    (hk : c.isMapList k = true) (hd : c.columnsOK k true = true)
    (hn : noncommuteList g k = true) : ¬ OrderAutomorphismsCommute c.Space :=
  not_orderAutomorphismsCommute_of_lists hg (columnsOK_sound hg hc).1 (columnsOK_sound hg hc).2
    hk (columnsOK_sound hk hd).1 (columnsOK_sound hk hd).2 hn

/-- Multiplying by this number repeats a block of width `n` exactly `k` times. -/
def repeats (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => 1 + 2 ^ n * repeats n k

theorem repeats_bit {n u i j k : ℕ} (hu : u < 2 ^ n) (hi : i < n) (hj : j < k) :
    (u * repeats n k).testBit (i + j * n) = u.testBit i := by
  induction k generalizing j with
  | zero => omega
  | succ k ih =>
    rw [repeats, Nat.mul_add, Nat.mul_one, Nat.mul_left_comm u (2 ^ n)]
    cases j with
    | zero =>
      simpa [hi, Nat.mod_eq_of_lt hu] using
        (Nat.testBit_mod_two_pow (u + 2 ^ n * (u * repeats n k)) n i).symm
    | succ j =>
      rw [Nat.succ_mul, ← Nat.add_assoc, Nat.testBit_add, Nat.add_mul_div_left _ _ (by positivity),
        Nat.div_eq_of_lt hu, Nat.zero_add]
      exact ih (by omega)

/-- Use one padding bit per row so that bit `j` of up mask `i`, repeated every
`n` bits, lines up with column `i` of the padded matrix after a shift by `i`. -/
def transposeOK (c : Code) (ups : List ℕ) : Bool :=
  let a := packRows (c.n + 1) c.rows
  let mask := packRows (c.n + 1) (List.replicate c.n 1)
  let copies := repeats c.n c.n
  Nat.beq ups.length c.n && allIdx (fun i u ↦ Nat.blt u (2 ^ c.n) &&
    Nat.beq ((a >>> i) &&& mask) ((u * copies) &&& mask)) ups 0

theorem upsOK_of_transposeOK {ups : List ℕ} (h : c.transposeOK ups = true) :
    c.upsOK ups = true := by
  simp only [transposeOK, upsOK, Bool.and_eq_true, Nat.beq_eq, allIdx_eq_true,
    Nat.blt_eq, Nat.zero_add] at h ⊢
  refine ⟨h.1, fun i hi ↦ Nat.eq_of_testBit_eq fun j ↦ ?_⟩
  have hi' : i < c.n := h.1 ▸ hi
  obtain ⟨hu, he⟩ := h.2 i hi
  by_cases hj : j < c.n
  · have hm : j < (List.replicate c.n 1).length := by simpa
    have mask : (packRows (c.n + 1) (List.replicate c.n 1)).testBit (j * (c.n + 1)) = true := by
      simpa using packRows_bit (Nat.zero_lt_succ c.n) hm
    have hj' : j < c.rows.length := hj
    have eq := congrArg (fun a : ℕ ↦ a.testBit (j * (c.n + 1))) he
    rw [Nat.testBit_and, Nat.testBit_and, mask, Bool.and_true, Bool.and_true,
      Nat.testBit_shiftRight, packRows_bit (Nat.lt_succ_of_lt hi') hj',
      show j * (c.n + 1) = j + j * c.n by rw [Nat.mul_succ, Nat.add_comm],
      repeats_bit hu hj hj, ← c.row_eq_getElem hj'] at eq
    rw [← eq]
    exact Bool.eq_iff_iff.mpr ((le_iff_testBit (x := (⟨i, hi'⟩ : c.Space))
      (y := (⟨j, hj⟩ : c.Space))).symm.trans testBit_up_iff_le.symm)
  · rw [Nat.testBit_lt_two_pow (hu.trans_le (Nat.pow_le_pow_right (by decide) (not_lt.mp hj)))]
    exact (Bool.eq_false_iff.mpr fun ht ↦ hj ((testBit_up_iff
      (x := (⟨i, hi'⟩ : c.Space))).mp ht).choose).symm

end TopologyByExample.FinitePoset.Code
