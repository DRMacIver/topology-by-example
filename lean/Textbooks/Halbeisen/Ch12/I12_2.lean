/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12
import Halbeisen.Ch04.I4_2
import Halbeisen.Ch12.I12_1

/-!
# Halbeisen 12.2: a dual form of Ramsey's theorem bounding the Hales–Jewett function

The item compares the Hales–Jewett number `HJ(n + 1, r)` with a Ramsey number. Put `l = HJ(n, r)`,
`a = (n + 1)^l - n^l`, `k = r^a` and `m = R^{2l-1}_k(2l)`; the claim is that `HJ(n + 1, r) < m`. The Lean statement
uses the glossary functions `halesJewettFunction` and `ramseyNumber`, with `l`, `a` and `k` as variables fixed by
equations, so that each is exactly the book's value.

Both glossary functions are least-element functions that take the junk value `0` when no bound exists, so the
statement takes the two existence results the book relies on as explicit hypotheses. The first, `hHJ`, is the
Hales–Jewett theorem (Theorem 12.1) for all positive `n` and `r`, with the positive bound it provides; it is needed
for both `HJ(n, r)` and `HJ(n + 1, r)`. The second, `hRam`, is the Finite Ramsey Theorem (Chapter 4) in the form
that a Ramsey bound exists whenever `0 < q ≤ p` and `0 < s`; it is needed for `R^{2l-1}_k(2l)`. The positivity
`0 < n` and `0 < r` is the book's standing hypothesis. Both hypotheses are theorems of the library (Theorem 12.1
and the Finite Ramsey Theorem 4.2), and the corollary `halesJewettFunction_succ_lt_ramseyNumber_of_pos` at the end
of the file discharges them, giving the bound with no hypotheses beyond positivity.

The proof follows the book's argument. A colouring of `(2l-1)`-element sets of naturals is built from the
colouring of the words of `(n + 1)`-letter alphabet; a homogeneous `2l`-element set from the Ramsey bound gives
equal colours for words that differ in one block, and an induction that replaces each letter `n` by `n - 1`
reduces the words to the Hales–Jewett line in `n` letters. Words are indexed by the number of points of the
homogeneous set lying at or below a position, which is how the book's blocks `I^f_j` are described.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Auxiliary notions for 12.2

For a finite set `s` of naturals and a position `x`, `hjBelow s x` counts the points of `s` at most `x`. A word
on the positions below `M` is determined by a finite set of breakpoints `s` and an index `d`: the letter at a
position `x` is the letter of the block with index `hjCnt s d x`, where `d` is the index at which a doubled
breakpoint is counted. The blocks with even index carry the constants `n - 1` and `n`, and the block with odd index
`2 i + 1` carries the value of the `i`-th coordinate. -/

/-- The number of points of `s` that are at most `x`. -/
private def hjBelow (s : Finset ℕ) (x : ℕ) : ℕ :=
  (s.filter (fun y => y ≤ x)).card

/-- The block index of the position `x` for the breakpoints `s`, where the index `d` marks the breakpoint
that is doubled. -/
private def hjCnt (s : Finset ℕ) (d x : ℕ) : ℕ :=
  hjBelow s x + if d < hjBelow s x then 1 else 0

/-- The letter of the block with index `j`: blocks with `j ≡ 0 mod 4` carry `n - 1`, blocks with `j ≡ 2 mod 4`
carry `n`, and the block with odd index `2 i + 1` carries the coordinate `h i`. -/
private def hjLetter {n l : ℕ} (h : Fin l → Fin (n + 1)) (j : ℕ) : Fin (n + 1) :=
  if j % 2 = 0 then (if j % 4 = 0 then ⟨n - 1, by omega⟩ else Fin.last n)
  else if hj : j / 2 < l then h ⟨j / 2, hj⟩ else ⟨0, by omega⟩

/-- The word of `h` on the positions below `M`, for the breakpoints `s` and the doubling index `d`. -/
private def hjWord {n l : ℕ} (M : ℕ) (h : Fin l → Fin (n + 1)) (s : Finset ℕ) (d : ℕ) :
    Fin M → Fin (n + 1) :=
  fun x => hjLetter h (hjCnt s d x.val)

/-- Replace every letter `n` of `h` by `n - 1`. -/
private def hjClamp {n l : ℕ} (h : Fin l → Fin (n + 1)) : Fin l → Fin (n + 1) :=
  fun j => if h j = Fin.last n then ⟨n - 1, by omega⟩ else h j

private lemma hjBelow_le (t : Finset ℕ) (x : ℕ) : hjBelow t x ≤ t.card :=
  Finset.card_filter_le _ _

private lemma hjCnt_eq (t : Finset ℕ) (N x : ℕ) (h : hjBelow t x ≤ N) : hjCnt t N x = hjBelow t x := by
  unfold hjCnt
  rw [ite_eq_right (show ¬ (N < hjBelow t x) by omega), add_zero]

private lemma hjBelow_erase (t : Finset ℕ) {w : ℕ} (hw : w ∈ t) (x : ℕ) :
    hjBelow (t.erase w) x + (if w ≤ x then 1 else 0) = hjBelow t x := by
  unfold hjBelow
  rw [Finset.filter_erase]
  by_cases hwx : w ≤ x
  · have hmem : w ∈ t.filter (fun y => y ≤ x) := Finset.mem_filter.mpr ⟨hw, hwx⟩
    rw [ite_eq_left hwx, Finset.card_erase_add_one hmem]
  · have hnot : w ∉ t.filter (fun y => y ≤ x) := fun h => hwx (Finset.mem_filter.mp h).2
    rw [ite_eq_right hwx, add_zero, Finset.erase_eq_of_notMem hnot]

/-- For `t` with `N` elements listed increasingly by its order embedding, the points of `t` at most `x` number
at least `k + 1` exactly when the `k`-th point is at most `x`. -/
private lemma hjBelow_ge_iff (t : Finset ℕ) (N : ℕ) (ht : t.card = N) (k : ℕ) (hk : k < N) (x : ℕ) :
    k + 1 ≤ hjBelow t x ↔ t.orderEmbOfFin ht ⟨k, hk⟩ ≤ x := by
  have hrange := Finset.range_orderEmbOfFin t ht
  constructor
  · intro hk'
    by_contra hlt
    push Not at hlt
    have hsub : t.filter (fun y => y ≤ x) ⊆
        (Finset.Iio (⟨k, hk⟩ : Fin N)).image (t.orderEmbOfFin ht) := by
      intro y hy
      rw [Finset.mem_filter] at hy
      obtain ⟨hyt, hyx⟩ := hy
      have hyr : y ∈ Set.range (t.orderEmbOfFin ht) := by rw [hrange]; exact hyt
      obtain ⟨j, rfl⟩ := hyr
      rw [Finset.mem_image]
      refine ⟨j, Finset.mem_Iio.mpr ?_, rfl⟩
      by_contra hjk
      push Not at hjk
      have hmono := (t.orderEmbOfFin ht).monotone hjk
      omega
    have h1 := Finset.card_le_card hsub
    have h2 := Finset.card_image_le (s := Finset.Iio (⟨k, hk⟩ : Fin N)) (f := t.orderEmbOfFin ht)
    have h3 : (Finset.Iio (⟨k, hk⟩ : Fin N)).card = k := Fin.card_Iio _
    unfold hjBelow at hk'
    omega
  · intro hle
    have hsub : (Finset.Iic (⟨k, hk⟩ : Fin N)).image (t.orderEmbOfFin ht) ⊆ t.filter (fun y => y ≤ x) := by
      intro y hy
      rw [Finset.mem_image] at hy
      obtain ⟨j, hj, rfl⟩ := hy
      rw [Finset.mem_Iic] at hj
      rw [Finset.mem_filter]
      exact ⟨Finset.orderEmbOfFin_mem t ht j, le_trans ((t.orderEmbOfFin ht).monotone hj) hle⟩
    have h1 := Finset.card_le_card hsub
    rw [Finset.card_image_of_injective _ (t.orderEmbOfFin ht).injective] at h1
    have h3 : (Finset.Iic (⟨k, hk⟩ : Fin N)).card = k + 1 := Fin.card_Iic _
    unfold hjBelow
    omega

private lemma hj_inside (t : Finset ℕ) (j u v : ℕ)
    (R1 : ∀ x, 2 * j + 1 ≤ hjBelow t x ↔ u ≤ x) (R2 : ∀ x, 2 * j + 1 + 1 ≤ hjBelow t x ↔ v ≤ x)
    (x : ℕ) (hin : u ≤ x ∧ x < v) : hjBelow t x = 2 * j + 1 := by
  obtain ⟨hux, hxv⟩ := hin
  have h1 := (R1 x).mpr hux
  have h2 : ¬ (2 * j + 1 + 1 ≤ hjBelow t x) := fun h => by
    have := (R2 x).mp h
    omega
  omega

private lemma hj_outside (t : Finset ℕ) (j u v : ℕ)
    (R1 : ∀ x, 2 * j + 1 ≤ hjBelow t x ↔ u ≤ x) (R2 : ∀ x, 2 * j + 1 + 1 ≤ hjBelow t x ↔ v ≤ x)
    (x : ℕ) (hin : ¬ (u ≤ x ∧ x < v)) : hjBelow t x ≠ 2 * j + 1 := by
  intro hP
  apply hin
  refine ⟨(R1 x).mp (by omega), ?_⟩
  by_contra hc
  push Not at hc
  have := (R2 x).mpr hc
  omega

/-- The block indices at a position `x` for the breakpoints `t`, where `u` and `v` are the points of rank `2 j`
and `2 j + 1` (0-based) of `t`. Without a doubling the index is the rank of `x`. Doubling `u` or `v` leaves the index
unchanged outside the interval `[u, v)`, and inside it changes the index to `2 j`, respectively `2 j + 2`. -/
private lemma hjCnt_triple (t : Finset ℕ) (N j u v : ℕ) (ht : t.card = N) (hu : u ∈ t) (hv : v ∈ t)
    (R1 : ∀ x, 2 * j + 1 ≤ hjBelow t x ↔ u ≤ x) (R2 : ∀ x, 2 * j + 1 + 1 ≤ hjBelow t x ↔ v ≤ x)
    (x : ℕ) :
    hjCnt t N x = hjBelow t x ∧
    hjCnt (t.erase u) (2 * j) x = (if u ≤ x ∧ x < v then 2 * j else hjBelow t x) ∧
    hjCnt (t.erase v) (2 * j) x = (if u ≤ x ∧ x < v then 2 * j + 1 + 1 else hjBelow t x) := by
  have hbu := hjBelow_erase t hu x
  have hbv := hjBelow_erase t hv x
  have hP := hjBelow_le t x
  refine ⟨hjCnt_eq t N x (by omega), ?_, ?_⟩
  · unfold hjCnt
    by_cases hux : u ≤ x
    · by_cases hxv : x < v
      · have hP1 : hjBelow t x = 2 * j + 1 := hj_inside t j u v R1 R2 x ⟨hux, hxv⟩
        have hbu' : hjBelow (t.erase u) x + 1 = hjBelow t x := by rw [← hbu, ite_eq_left hux]
        rw [ite_eq_left (show u ≤ x ∧ x < v from ⟨hux, hxv⟩)]
        split_ifs <;> omega
      · have hP2 : 2 * j + 1 + 1 ≤ hjBelow t x := (R2 x).mpr (by omega)
        have hbu' : hjBelow (t.erase u) x + 1 = hjBelow t x := by rw [← hbu, ite_eq_left hux]
        rw [ite_eq_right (show ¬ (u ≤ x ∧ x < v) from fun h => hxv h.2)]
        split_ifs <;> omega
    · have hP0 : ¬ (2 * j + 1 ≤ hjBelow t x) := fun h => hux ((R1 x).mp h)
      have hbu' : hjBelow (t.erase u) x = hjBelow t x := by rw [← hbu, ite_eq_right hux, add_zero]
      rw [ite_eq_right (show ¬ (u ≤ x ∧ x < v) from fun h => hux h.1)]
      split_ifs <;> omega
  · unfold hjCnt
    by_cases hux : u ≤ x
    · by_cases hxv : x < v
      · have hP1 : hjBelow t x = 2 * j + 1 := hj_inside t j u v R1 R2 x ⟨hux, hxv⟩
        have hbv' : hjBelow (t.erase v) x = hjBelow t x := by
          rw [← hbv, ite_eq_right (show ¬ v ≤ x by omega), add_zero]
        rw [ite_eq_left (show u ≤ x ∧ x < v from ⟨hux, hxv⟩)]
        split_ifs <;> omega
      · have hP2 : 2 * j + 1 + 1 ≤ hjBelow t x := (R2 x).mpr (by omega)
        have hbv' : hjBelow (t.erase v) x + 1 = hjBelow t x := by
          rw [← hbv, ite_eq_left (show v ≤ x by omega)]
        rw [ite_eq_right (show ¬ (u ≤ x ∧ x < v) from fun h => hxv h.2)]
        split_ifs <;> omega
    · have hvx : ¬ v ≤ x := fun h => hux ((R1 x).mp (by have := (R2 x).mpr h; omega))
      have hP0 : ¬ (2 * j + 1 ≤ hjBelow t x) := fun h => hux ((R1 x).mp h)
      have hbv' : hjBelow (t.erase v) x = hjBelow t x := by rw [← hbv, ite_eq_right hvx, add_zero]
      rw [ite_eq_right (show ¬ (u ≤ x ∧ x < v) from fun h => hux h.1)]
      split_ifs <;> omega

/-! ### Letters of the blocks -/

private lemma hjLetter_odd {n l : ℕ} (h : Fin l → Fin (n + 1)) (j : Fin l) :
    hjLetter h (2 * j.val + 1) = h j := by
  have hjl := j.isLt
  unfold hjLetter
  rw [ite_eq_right (show ¬ ((2 * j.val + 1) % 2 = 0) by omega),
    dite_eq_left (show (2 * j.val + 1) / 2 < l by omega)]
  congr 1
  exact Fin.ext (show (2 * j.val + 1) / 2 = j.val by omega)

private lemma hjLetter_even_zero {n l : ℕ} (h : Fin l → Fin (n + 1)) (i : ℕ) (hi : i % 2 = 0) :
    hjLetter h (2 * i) = ⟨n - 1, by omega⟩ := by
  unfold hjLetter
  rw [ite_eq_left (show (2 * i) % 2 = 0 by omega), ite_eq_left (show (2 * i) % 4 = 0 by omega)]

private lemma hjLetter_even_last {n l : ℕ} (h : Fin l → Fin (n + 1)) (i : ℕ) (hi : i % 2 = 1) :
    hjLetter h (2 * i) = Fin.last n := by
  unfold hjLetter
  rw [ite_eq_left (show (2 * i) % 2 = 0 by omega), ite_eq_right (show ¬ ((2 * i) % 4 = 0) by omega)]

private lemma hjLetter_succ_last {n l : ℕ} (h : Fin l → Fin (n + 1)) (i : ℕ) (hi : i % 2 = 0) :
    hjLetter h (2 * i + 1 + 1) = Fin.last n := by
  unfold hjLetter
  rw [ite_eq_left (show (2 * i + 1 + 1) % 2 = 0 by omega), ite_eq_right (show ¬ ((2 * i + 1 + 1) % 4 = 0) by omega)]

private lemma hjLetter_succ_zero {n l : ℕ} (h : Fin l → Fin (n + 1)) (i : ℕ) (hi : i % 2 = 1) :
    hjLetter h (2 * i + 1 + 1) = ⟨n - 1, by omega⟩ := by
  unfold hjLetter
  rw [ite_eq_left (show (2 * i + 1 + 1) % 2 = 0 by omega), ite_eq_left (show (2 * i + 1 + 1) % 4 = 0 by omega)]

private lemma hjLetter_update {n l : ℕ} (h : Fin l → Fin (n + 1)) (i : Fin l) (v : Fin (n + 1))
    (a : ℕ) (ha : a ≠ 2 * i.val + 1) :
    hjLetter (Function.update h i v) a = hjLetter h a := by
  unfold hjLetter
  by_cases hodd : a % 2 = 0
  · rw [ite_eq_left hodd, ite_eq_left hodd]
  · rw [ite_eq_right hodd, ite_eq_right hodd]
    by_cases hl : a / 2 < l
    · rw [dite_eq_left hl, dite_eq_left hl]
      apply Function.update_of_ne
      intro heq
      apply ha
      have h' : a / 2 = i.val := congrArg Fin.val heq
      omega
    · rw [dite_eq_right hl, dite_eq_right hl]

private lemma hjLetter_congr {n l : ℕ} (h h' : Fin l → Fin (n + 1)) (a : ℕ)
    (H : ∀ j : Fin l, 2 * j.val + 1 = a → h j = h' j) : hjLetter h a = hjLetter h' a := by
  unfold hjLetter
  by_cases hodd : a % 2 = 0
  · rw [ite_eq_left hodd, ite_eq_left hodd]
  · rw [ite_eq_right hodd, ite_eq_right hodd]
    by_cases hl : a / 2 < l
    · rw [dite_eq_left hl, dite_eq_left hl]
      exact H ⟨a / 2, hl⟩ (by show 2 * (a / 2) + 1 = a; omega)
    · rw [dite_eq_right hl, dite_eq_right hl]

/-! ### Words of the blocks with the breakpoints of a homogeneous set -/

private lemma hjWord_erase_u {n l M : ℕ} (h : Fin l → Fin (n + 1)) (t : Finset ℕ) (ht : t.card = 2 * l)
    (j : Fin l) (hj : h j = Fin.last n) (u v : ℕ) (hu : u ∈ t) (hv : v ∈ t)
    (R1 : ∀ x, 2 * j.val + 1 ≤ hjBelow t x ↔ u ≤ x)
    (R2 : ∀ x, 2 * j.val + 1 + 1 ≤ hjBelow t x ↔ v ≤ x) (hodd : j.val % 2 = 1) :
    hjWord M h t (2 * l) = hjWord M h (t.erase u) (2 * j.val) := by
  funext x
  obtain ⟨c1, c2, -⟩ := hjCnt_triple t (2 * l) j.val u v ht hu hv R1 R2 x.val
  unfold hjWord
  rw [c1, c2]
  by_cases hin : u ≤ x.val ∧ x.val < v
  · rw [ite_eq_left hin, hj_inside t j.val u v R1 R2 x.val hin, hjLetter_odd h j, hj,
      hjLetter_even_last h j.val hodd]
  · rw [ite_eq_right hin]

private lemma hjWord_erase_v {n l M : ℕ} (h : Fin l → Fin (n + 1)) (t : Finset ℕ) (ht : t.card = 2 * l)
    (j : Fin l) (hj : h j = Fin.last n) (u v : ℕ) (hu : u ∈ t) (hv : v ∈ t)
    (R1 : ∀ x, 2 * j.val + 1 ≤ hjBelow t x ↔ u ≤ x)
    (R2 : ∀ x, 2 * j.val + 1 + 1 ≤ hjBelow t x ↔ v ≤ x) (heven : j.val % 2 = 0) :
    hjWord M h t (2 * l) = hjWord M h (t.erase v) (2 * j.val) := by
  funext x
  obtain ⟨c1, -, c3⟩ := hjCnt_triple t (2 * l) j.val u v ht hu hv R1 R2 x.val
  unfold hjWord
  rw [c1, c3]
  by_cases hin : u ≤ x.val ∧ x.val < v
  · rw [ite_eq_left hin, hj_inside t j.val u v R1 R2 x.val hin, hjLetter_odd h j, hj,
      hjLetter_succ_last h j.val heven]
  · rw [ite_eq_right hin]

private lemma hjWord_upd_erase_v {n l M : ℕ} (h : Fin l → Fin (n + 1)) (t : Finset ℕ)
    (ht : t.card = 2 * l) (j : Fin l) (_hj : h j = Fin.last n) (u v : ℕ) (hu : u ∈ t) (hv : v ∈ t)
    (R1 : ∀ x, 2 * j.val + 1 ≤ hjBelow t x ↔ u ≤ x)
    (R2 : ∀ x, 2 * j.val + 1 + 1 ≤ hjBelow t x ↔ v ≤ x) (hodd : j.val % 2 = 1) :
    hjWord M (Function.update h j ⟨n - 1, by omega⟩) t (2 * l) = hjWord M h (t.erase v) (2 * j.val) := by
  funext x
  obtain ⟨c1, -, c3⟩ := hjCnt_triple t (2 * l) j.val u v ht hu hv R1 R2 x.val
  unfold hjWord
  rw [c1, c3]
  by_cases hin : u ≤ x.val ∧ x.val < v
  · rw [ite_eq_left hin, hj_inside t j.val u v R1 R2 x.val hin, hjLetter_odd, Function.update_self,
      hjLetter_succ_zero h j.val hodd]
  · rw [ite_eq_right hin, hjLetter_update h j _ _ (hj_outside t j.val u v R1 R2 x.val hin)]

private lemma hjWord_upd_erase_u {n l M : ℕ} (h : Fin l → Fin (n + 1)) (t : Finset ℕ)
    (ht : t.card = 2 * l) (j : Fin l) (_hj : h j = Fin.last n) (u v : ℕ) (hu : u ∈ t) (hv : v ∈ t)
    (R1 : ∀ x, 2 * j.val + 1 ≤ hjBelow t x ↔ u ≤ x)
    (R2 : ∀ x, 2 * j.val + 1 + 1 ≤ hjBelow t x ↔ v ≤ x) (heven : j.val % 2 = 0) :
    hjWord M (Function.update h j ⟨n - 1, by omega⟩) t (2 * l) = hjWord M h (t.erase u) (2 * j.val) := by
  funext x
  obtain ⟨c1, c2, -⟩ := hjCnt_triple t (2 * l) j.val u v ht hu hv R1 R2 x.val
  unfold hjWord
  rw [c1, c2]
  by_cases hin : u ≤ x.val ∧ x.val < v
  · rw [ite_eq_left hin, hj_inside t j.val u v R1 R2 x.val hin, hjLetter_odd, Function.update_self,
      hjLetter_even_zero h j.val heven]
  · rw [ite_eq_right hin, hjLetter_update h j _ _ (hj_outside t j.val u v R1 R2 x.val hin)]

/-- One exchange step: if the two words with the doubled breakpoint at `j` have equal colours, then the word of
`h` and the word of `h` with coordinate `j` lowered from `n` to `n - 1` have equal colours. -/
private lemma hj_step {n l M : ℕ} {ρ : Type*} (π : (Fin M → Fin (n + 1)) → ρ) (t : Finset ℕ)
    (ht : t.card = 2 * l) (h : Fin l → Fin (n + 1)) (j : Fin l) (hj : h j = Fin.last n)
    (u v : ℕ) (hu : u ∈ t) (hv : v ∈ t)
    (R1 : ∀ x, 2 * j.val + 1 ≤ hjBelow t x ↔ u ≤ x)
    (R2 : ∀ x, 2 * j.val + 1 + 1 ≤ hjBelow t x ↔ v ≤ x)
    (hstar : π (hjWord M h (t.erase u) (2 * j.val)) = π (hjWord M h (t.erase v) (2 * j.val))) :
    π (hjWord M h t (2 * l)) = π (hjWord M (Function.update h j ⟨n - 1, by omega⟩) t (2 * l)) := by
  by_cases hodd : j.val % 2 = 1
  · rw [hjWord_erase_u h t ht j hj u v hu hv R1 R2 hodd, hstar,
      ← hjWord_upd_erase_v h t ht j hj u v hu hv R1 R2 hodd]
  · have heven : j.val % 2 = 0 := by omega
    rw [hjWord_erase_v h t ht j hj u v hu hv R1 R2 heven, ← hstar,
      ← hjWord_upd_erase_u h t ht j hj u v hu hv R1 R2 heven]

/-! ### Clamping and the chain of exchange steps -/

private lemma hjClamp_id {n l : ℕ} (h : Fin l → Fin (n + 1)) (hex : ¬ ∃ j, h j = Fin.last n) :
    hjClamp h = h := by
  funext j
  unfold hjClamp
  rw [ite_eq_right (fun hj => hex ⟨j, hj⟩)]

private lemma hjClamp_update {n l : ℕ} (h : Fin l → Fin (n + 1)) (i : Fin l) (hi : h i = Fin.last n)
    (hn : 0 < n) :
    hjClamp (Function.update h i ⟨n - 1, by omega⟩) = hjClamp h := by
  have hne : (⟨n - 1, by omega⟩ : Fin (n + 1)) ≠ Fin.last n := by
    intro h'
    have : n - 1 = n := congrArg Fin.val h'
    omega
  funext j
  unfold hjClamp
  by_cases hji : j = i
  · subst hji
    simp [hi, hne]
  · simp [Function.update_of_ne hji]

private lemma hj_chain {n l M : ℕ} {ρ : Type*} (π : (Fin M → Fin (n + 1)) → ρ) (t : Finset ℕ) (N : ℕ)
    (hn : 0 < n)
    (hstep : ∀ (h : Fin l → Fin (n + 1)) (hex : ∃ j, h j = Fin.last n),
      π (hjWord M h t N) = π (hjWord M (Function.update h (Classical.choose hex) ⟨n - 1, by omega⟩) t N)) :
    ∀ (c : ℕ) (h : Fin l → Fin (n + 1)),
      (Finset.univ.filter (fun j => h j = Fin.last n)).card ≤ c →
        π (hjWord M h t N) = π (hjWord M (hjClamp h) t N) := by
  intro c
  induction c with
  | zero =>
    intro h hc
    by_cases hex : ∃ j, h j = Fin.last n
    · obtain ⟨j, hj⟩ := hex
      have hpos : 0 < (Finset.univ.filter (fun j => h j = Fin.last n)).card :=
        Finset.card_pos.mpr ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ j, hj⟩⟩
      omega
    · rw [hjClamp_id h hex]
  | succ c ih =>
    intro h hc
    by_cases hex : ∃ j, h j = Fin.last n
    · have hj := Classical.choose_spec hex
      have hmem : Classical.choose hex ∈ Finset.univ.filter (fun j => h j = Fin.last n) :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj⟩
      have hne : (⟨n - 1, by omega⟩ : Fin (n + 1)) ≠ Fin.last n := by
        intro h'
        have : n - 1 = n := congrArg Fin.val h'
        omega
      have hfilt : Finset.univ.filter
          (fun j => Function.update h (Classical.choose hex) ⟨n - 1, by omega⟩ j = Fin.last n)
          = (Finset.univ.filter (fun j => h j = Fin.last n)).erase (Classical.choose hex) := by
        ext j
        by_cases hji : j = Classical.choose hex
        · subst hji
          simp [hne]
        · simp [hji]
      have hcard : (Finset.univ.filter
          (fun j => Function.update h (Classical.choose hex) ⟨n - 1, by omega⟩ j = Fin.last n)).card ≤ c := by
        rw [hfilt, Finset.card_erase_of_mem hmem]
        omega
      rw [hstep h hex, ih (Function.update h (Classical.choose hex) ⟨n - 1, by omega⟩) hcard,
        hjClamp_update h (Classical.choose hex) hj hn]
    · rw [hjClamp_id h hex]

/-! ### Cardinality of the coordinates that take the value `n` -/

private lemma hj_card (n l : ℕ) :
    Fintype.card {h : Fin l → Fin (n + 1) // ∃ j, h j = Fin.last n} = (n + 1) ^ l - n ^ l := by
  have h1 := Fintype.card_subtype_compl (fun h : Fin l → Fin (n + 1) => ∃ j, h j = Fin.last n)
  have h2 : Fintype.card {h : Fin l → Fin (n + 1) // ¬ ∃ j, h j = Fin.last n} = n ^ l := by
    rw [Fintype.card_congr (Equiv.subtypeEquivRight (fun h => not_exists))]
    rw [Fintype.card_congr (Equiv.subtypePiEquivPi (p := fun _ b => b ≠ Fin.last n)), Fintype.card_pi]
    have h4 : ∀ _ : Fin l, Fintype.card {b : Fin (n + 1) // b ≠ Fin.last n} = n := by
      intro _
      rw [Fintype.card_subtype]
      simp [Finset.filter_ne']
    rw [Finset.prod_congr rfl (fun i _ => h4 i), Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  have h3 : Fintype.card (Fin l → Fin (n + 1)) = (n + 1) ^ l := by simp
  have h5 : Fintype.card {h : Fin l → Fin (n + 1) // ∃ j, h j = Fin.last n} ≤ (n + 1) ^ l := by
    rw [← h3]
    exact Fintype.card_subtype_le _
  rw [h2, h3] at h1
  omega

/-! ### The theorem -/

/-- Halbeisen 12.2. For positive `n` and `r`, with `l = HJ(n, r)`, `a = (n + 1)^l - n^l` and `k = r^a`, the
Hales–Jewett number `HJ(n + 1, r)` is strictly less than the Ramsey number `R^{2l-1}_k(2l)`. -/
theorem halesJewettFunction_succ_lt_ramseyNumber
    (hHJ : ∀ n s : ℕ, 0 < n → 0 < s → ∃ l : ℕ, 0 < l ∧ IsHalesJewettBound n s l)
    (hRam : ∀ q s p : ℕ, 0 < q → q ≤ p → 0 < s → ∃ m : ℕ, IsRamseyBound q s p m)
    (n r l a k : ℕ) (hn : 0 < n) (hr : 0 < r)
    (hl : l = halesJewettFunction n r)
    (ha : a = (n + 1) ^ l - n ^ l)
    (hk : k = r ^ a) :
    halesJewettFunction (n + 1) r < ramseyNumber (2 * l - 1) k (2 * l) := by
  classical
  have hbdl : IsHalesJewettBound n r l := by
    obtain ⟨l0, -, hl0⟩ := hHJ n r hn hr
    rw [hl]
    exact isHalesJewettBound_halesJewettFunction ⟨l0, hl0⟩
  have hlpos : 0 < l := by
    obtain ⟨s, hs, -⟩ := hbdl (fun _ => ⟨0, hr⟩)
    obtain ⟨i, -⟩ := hs
    exact i.pos
  have hk_pos : 0 < k := by
    rw [hk]
    exact pow_pos hr a
  have hmR := isRamseyBound_ramseyNumber (hRam (2 * l - 1) k (2 * l) (by omega) (by omega) hk_pos)
  set m := ramseyNumber (2 * l - 1) k (2 * l) with hm_def
  have hmpos : 0 < m := by
    obtain ⟨t, htm, htc, -⟩ := hmR (fun _ => ⟨0, hk_pos⟩)
    obtain ⟨y, hy⟩ : t.Nonempty := by
      rw [← Finset.card_pos]
      omega
    exact lt_of_le_of_lt (Nat.zero_le y) (Finset.mem_range.mp (htm hy))
  have hmain : IsHalesJewettBound (n + 1) r (m - 1) := by
    intro π
    have hcardH := hj_card n l
    rw [← ha] at hcardH
    let eqc : ({h : Fin l → Fin (n + 1) // ∃ j, h j = Fin.last n} → Fin r) ≃ Fin k :=
      Fintype.equivFinOfCardEq (by rw [Fintype.card_fun, Fintype.card_fin, hcardH, hk])
    let τ : Finset ℕ → Fin k := fun s =>
      eqc (fun h => π (hjWord (m - 1) h.1 s (2 * (Classical.choose h.2).val)))
    obtain ⟨t, htm, htc, hthom⟩ := hmR τ
    have hthom' := hthom
    unfold IsHomogeneous IsMonochromatic at hthom'
    obtain ⟨c, hc⟩ := hthom'
    -- the colours of the (2l-1)-subsets of `t` agree at each coordinate
    have hstar : ∀ s0 s1 : Finset ℕ, s0 ⊆ t → s1 ⊆ t → s0.card = 2 * l - 1 → s1.card = 2 * l - 1 →
        ∀ (h : Fin l → Fin (n + 1)) (hex : ∃ j, h j = Fin.last n),
          π (hjWord (m - 1) h s0 (2 * (Classical.choose hex).val))
            = π (hjWord (m - 1) h s1 (2 * (Classical.choose hex).val)) := by
      intro s0 s1 h0 h1 c0' c1' h hex
      have m0 : s0 ∈ finSubsets (t : Set ℕ) (2 * l - 1) := by
        unfold finSubsets
        exact ⟨Finset.coe_subset.mpr h0, c0'⟩
      have m1 : s1 ∈ finSubsets (t : Set ℕ) (2 * l - 1) := by
        unfold finSubsets
        exact ⟨Finset.coe_subset.mpr h1, c1'⟩
      have e0 : τ s0 = c := hc s0 m0
      have e1 : τ s1 = c := hc s1 m1
      have hF := eqc.injective (e0.trans e1.symm)
      exact congrFun hF ⟨h, hex⟩
    have hstep : ∀ (h : Fin l → Fin (n + 1)) (hex : ∃ j, h j = Fin.last n),
        π (hjWord (m - 1) h t (2 * l))
          = π (hjWord (m - 1) (Function.update h (Classical.choose hex) ⟨n - 1, by omega⟩) t (2 * l)) := by
      intro h hex
      have hj := Classical.choose_spec hex
      have hjl := (Classical.choose hex).isLt
      obtain ⟨u, hu_eq⟩ : ∃ u, u = t.orderEmbOfFin htc ⟨2 * (Classical.choose hex).val, by omega⟩ :=
        ⟨_, rfl⟩
      obtain ⟨v, hv_eq⟩ : ∃ v, v = t.orderEmbOfFin htc ⟨2 * (Classical.choose hex).val + 1, by omega⟩ :=
        ⟨_, rfl⟩
      have hu : u ∈ t := by
        rw [hu_eq]
        exact Finset.orderEmbOfFin_mem t htc _
      have hv : v ∈ t := by
        rw [hv_eq]
        exact Finset.orderEmbOfFin_mem t htc _
      have R1 : ∀ x, 2 * (Classical.choose hex).val + 1 ≤ hjBelow t x ↔ u ≤ x := by
        intro x
        rw [hu_eq]
        exact hjBelow_ge_iff t (2 * l) htc _ _ x
      have R2 : ∀ x, 2 * (Classical.choose hex).val + 1 + 1 ≤ hjBelow t x ↔ v ≤ x := by
        intro x
        rw [hv_eq]
        exact hjBelow_ge_iff t (2 * l) htc _ _ x
      have hcu : (t.erase u).card = 2 * l - 1 := by
        rw [Finset.card_erase_of_mem hu, htc]
      have hcv : (t.erase v).card = 2 * l - 1 := by
        rw [Finset.card_erase_of_mem hv, htc]
      have hs := hstar (t.erase u) (t.erase v) (Finset.erase_subset _ _) (Finset.erase_subset _ _)
        hcu hcv h hex
      exact hj_step π t htc h (Classical.choose hex) hj u v hu hv R1 R2 hs
    have hchain := hj_chain π t (2 * l) hn hstep
    -- the Hales–Jewett line in `n` letters
    obtain ⟨s0, hs0, g0, c0, hline⟩ := hbdl (fun f : Fin l → Fin n =>
      π (hjWord (m - 1) (fun j => Fin.castSucc (f j)) t (2 * l)))
    let hd : Fin (n + 1) → Fin l → Fin (n + 1) := fun d j =>
      if j ∈ s0 then d else Fin.castSucc (g0 j)
    have hnB : (⟨n - 1, by omega⟩ : Fin (n + 1)) ≠ Fin.last n := by
      intro h'
      have : n - 1 = n := congrArg Fin.val h'
      omega
    have hdl : ∀ d : Fin (n + 1), d ≠ Fin.last n → π (hjWord (m - 1) (hd d) t (2 * l)) = c0 := by
      intro d hd_ne
      have hdn : d.val < n := by
        have h1 := d.isLt
        have h2 : d.val ≠ n := fun h => hd_ne (Fin.ext h)
        omega
      let f : Fin l → Fin n := fun j => if j ∈ s0 then ⟨d.val, hdn⟩ else g0 j
      have hfeq : (fun j => Fin.castSucc (f j)) = hd d := by
        funext j
        by_cases hj : j ∈ s0
        · simp only [f, hd, hj, ite_true]
          exact Fin.ext rfl
        · simp only [f, hd, hj, ite_false]
      have hfc := hline f (fun i hi => by simp [f, hi]) (fun i hi j hj => by simp [f, hi, hj])
      have hfc' : π (hjWord (m - 1) (fun j => Fin.castSucc (f j)) t (2 * l)) = c0 := hfc
      rw [hfeq] at hfc'
      exact hfc'
    have hdall : ∀ d : Fin (n + 1), π (hjWord (m - 1) (hd d) t (2 * l)) = c0 := by
      intro d
      by_cases hdl0 : d = Fin.last n
      · subst hdl0
        rw [hchain _ (hd (Fin.last n)) le_rfl]
        have hcl : hjClamp (hd (Fin.last n)) = hd ⟨n - 1, by omega⟩ := by
          funext j
          have hne : Fin.castSucc (g0 j) ≠ Fin.last n := ne_of_lt (Fin.castSucc_lt_last _)
          by_cases hj : j ∈ s0
          · simp [hjClamp, hd, hj]
          · simp [hjClamp, hd, hj, hne]
        rw [hcl]
        exact hdl _ hnB
      · exact hdl d hdl0
    -- the positions of the line
    let S : Finset (Fin (m - 1)) :=
      Finset.univ.filter (fun x => ∃ j ∈ s0, hjBelow t x.val = 2 * j.val + 1)
    have hSne : S.Nonempty := by
      obtain ⟨j, hj⟩ := hs0
      have hjl := j.isLt
      obtain ⟨x, hxP, hxm⟩ : ∃ x : ℕ, hjBelow t x = 2 * j.val + 1 ∧ x < m - 1 := by
        obtain ⟨u, hu_eq⟩ : ∃ u, u = t.orderEmbOfFin htc ⟨2 * j.val, by omega⟩ := ⟨_, rfl⟩
        obtain ⟨v, hv_eq⟩ : ∃ v, v = t.orderEmbOfFin htc ⟨2 * j.val + 1, by omega⟩ := ⟨_, rfl⟩
        have hu : u ∈ t := by
          rw [hu_eq]
          exact Finset.orderEmbOfFin_mem t htc _
        have hv : v ∈ t := by
          rw [hv_eq]
          exact Finset.orderEmbOfFin_mem t htc _
        have hvm : v < m := Finset.mem_range.mp (htm hv)
        have R1 : ∀ x, 2 * j.val + 1 ≤ hjBelow t x ↔ u ≤ x := by
          intro x
          rw [hu_eq]
          exact hjBelow_ge_iff t (2 * l) htc _ _ x
        have R2 : ∀ x, 2 * j.val + 1 + 1 ≤ hjBelow t x ↔ v ≤ x := by
          intro x
          rw [hv_eq]
          exact hjBelow_ge_iff t (2 * l) htc _ _ x
        have huv : u < v := by
          rw [hu_eq, hv_eq]
          exact (t.orderEmbOfFin htc).strictMono (Fin.mk_lt_mk.mpr (by omega))
        refine ⟨u, ?_, by omega⟩
        have A : 2 * j.val + 1 ≤ hjBelow t u := (R1 u).mpr le_rfl
        have B : ¬ (2 * j.val + 1 + 1 ≤ hjBelow t u) := fun h => by
          have := (R2 u).mp h
          omega
        omega
      exact ⟨⟨x, hxm⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, j, hj, hxP⟩⟩
    refine ⟨S, hSne, hjWord (m - 1) (hd 0) t (2 * l), c0, ?_⟩
    intro f hf1 hf2
    obtain ⟨x0, hx0⟩ := hSne
    have hle : ∀ x : Fin (m - 1), hjBelow t x.val ≤ 2 * l := fun x => by
      have := hjBelow_le t x.val
      omega
    have hindep : ∀ x : Fin (m - 1), x ∉ S → ∀ d d' : Fin (n + 1),
        hjWord (m - 1) (hd d) t (2 * l) x = hjWord (m - 1) (hd d') t (2 * l) x := by
      intro x hxS d d'
      unfold hjWord
      rw [hjCnt_eq t (2 * l) x.val (hle x)]
      apply hjLetter_congr
      intro j hj
      have hjn : j ∉ s0 := fun hm => hxS (Finset.mem_filter.mpr ⟨Finset.mem_univ _, j, hm, hj.symm⟩)
      simp [hd, hjn]
    have hfeq : f = hjWord (m - 1) (hd (f x0)) t (2 * l) := by
      funext x
      by_cases hxS : x ∈ S
      · obtain ⟨-, j, hj, hPj⟩ := Finset.mem_filter.mp hxS
        rw [hf2 x hxS x0 hx0]
        unfold hjWord
        rw [hjCnt_eq t (2 * l) x.val (hle x), hPj, hjLetter_odd]
        simp [hd, hj]
      · rw [hf1 x hxS]
        exact hindep x hxS 0 (f x0)
    rw [hfeq]
    exact hdall (f x0)
  exact lt_of_le_of_lt (halesJewettFunction_le hmain) (by omega)

/-- Halbeisen 12.2, unconditional form. For positive `n` and `r`, with `l = HJ(n, r)`, `a = (n + 1)^l - n^l`
and `k = r^a`, the Hales–Jewett number `HJ(n + 1, r)` is strictly less than the Ramsey number `R^{2l-1}_k(2l)`.
The two existence hypotheses of `halesJewettFunction_succ_lt_ramseyNumber` are discharged by the Hales–Jewett
theorem (Theorem 12.1, `exists_positive_hales_jewett_bound`) and the Finite Ramsey Theorem (Theorem 4.2,
`finite_ramsey_theorem`). -/
theorem halesJewettFunction_succ_lt_ramseyNumber_of_pos (n r l a k : ℕ) (hn : 0 < n) (hr : 0 < r)
    (hl : l = halesJewettFunction n r)
    (ha : a = (n + 1) ^ l - n ^ l)
    (hk : k = r ^ a) :
    halesJewettFunction (n + 1) r < ramseyNumber (2 * l - 1) k (2 * l) := by
  refine halesJewettFunction_succ_lt_ramseyNumber exists_positive_hales_jewett_bound ?_ n r l a k hn hr hl ha hk
  intro q s p _ hqp hs
  obtain ⟨N, -, hN⟩ := finite_ramsey_theorem p q s hs hqp
  refine ⟨N, fun π => ?_⟩
  obtain ⟨H, ⟨hHsub, hHcard⟩, hHom⟩ := hN π
  exact ⟨H, fun x hx => Finset.mem_range.2 (hHsub (Finset.mem_coe.2 hx)), hHcard, hHom⟩

end Halbeisen
