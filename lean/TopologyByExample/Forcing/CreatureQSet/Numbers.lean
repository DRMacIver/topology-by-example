/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Computability.Primrec.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# The numerical parameters

We define fast growing sequences of natural numbers: at the place `j` the points are the numbers
below `2 ^ k j`, a family of `N j` sets of points realises all patterns on `m j` points, and `C j`
colours are allowed. The number `C j` is much larger than `2 ^ k (j - 1)`, and `2 ^ k j` is much
larger than the products of the numbers `N i` with `i ≤ j`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.CreatureQSet

/-- Iterated exponentials. -/
def tower (a p : ℕ) : ℕ := a.rec p fun _ q ↦ 2 ^ q

/-- The number of colours, given by the place and the previous logarithm. -/
def colours (j p : ℕ) : ℕ := tower j (2 ^ p + j + 2)

/-- The logarithm of the logarithm of the number of points. -/
def height (j p : ℕ) : ℕ := 2 ^ (8 * (colours j p + colours j p ^ j) + 16)

/-- The logarithm of the number of points, given by the place and the previous logarithm. -/
def nextLog (j p : ℕ) : ℕ := 2 ^ height j p

namespace Num

/-- The logarithm of the number of points at the place `j`. -/
def k (j : ℕ) : ℕ := j.rec (nextLog 0 0) fun i p ↦ nextLog (i + 1) p

/-- The logarithm of the number of points at the previous place. -/
def prev (j : ℕ) : ℕ := j.casesOn 0 k

/-- The number of colours at the place `j`. -/
def C (j : ℕ) : ℕ := colours j (prev j)

/-- The size of the patterns at the place `j`. -/
def m (j : ℕ) : ℕ := C j ^ j

/-- The number of labels at the place `j`. -/
def N (j : ℕ) : ℕ := k j ^ m j * 2 ^ 2 ^ m j

/-- The number of points at the place `j`. -/
def P (j : ℕ) : ℕ := 2 ^ k j

/-- The number of nodes of length `j + 1`, multiplied by a bound for the number of fixed points and
by `j + 1`. -/
def W (j : ℕ) : ℕ := (∏ i ∈ Finset.range (j + 1), N i) * (2 * m j) * (j + 1)

/-- The width of the slaloms avoided in the ground model. -/
def s (j : ℕ) : ℕ := 2 ^ (k j / 2)

/-- The width of the slaloms avoided in larger models. -/
def s' (j : ℕ) : ℕ := 2 ^ (k j / 4)

/-- The recursion for the logarithms. -/
theorem k_eq (j : ℕ) : k j = 2 ^ height j (prev j) := by
  have : k j = nextLog j (prev j) := by cases j <;> rfl
  rw [this, nextLog]

end Num

/-- Towers are at least as large as the number at the top. -/
theorem le_tower (a p : ℕ) : p ≤ tower a p := by
  induction a with
  | zero => exact le_rfl
  | succ a ih => exact ih.trans Nat.lt_two_pow_self.le

/-- Towers are increasing in the height. -/
theorem tower_mono_left {a b : ℕ} (h : a ≤ b) (p : ℕ) : tower a p ≤ tower b p := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans Nat.lt_two_pow_self.le

/-- Towers are increasing in the number at the top. -/
theorem tower_mono_right (a : ℕ) {p q : ℕ} (h : p ≤ q) : tower a p ≤ tower a q := by
  induction a with
  | zero => exact h
  | succ a ih => exact Nat.pow_le_pow_right two_pos ih

namespace Num

/-- The number of colours exceeds the place. -/
theorem add_two_le_C (j : ℕ) : j + 2 ≤ C j :=
  (Nat.add_le_add_right (Nat.le_add_left j _) 2).trans (le_tower j _)

/-- The number of colours is at least the previous number of points. -/
theorem two_pow_prev_le (j : ℕ) : 2 ^ prev j ≤ C j :=
  ((Nat.le_add_right _ j).trans (Nat.le_add_right _ 2)).trans (le_tower j _)

/-- Patterns are nonempty. -/
theorem one_le_m (j : ℕ) : 1 ≤ m j := Nat.one_le_pow _ _ (by have := add_two_le_C j; omega)

/-- The number of points is positive. -/
theorem k_pos (j : ℕ) : 0 < k j := k_eq j ▸ Nat.two_pow_pos _

/-- The number of labels is positive. -/
theorem N_pos (j : ℕ) : 0 < N j :=
  Nat.mul_pos (Nat.pow_pos (k_pos j)) (Nat.two_pow_pos _)

private theorem height_eq (j : ℕ) : height j (prev j) = 2 ^ (8 * (C j + m j) + 16) := rfl

private theorem main_step (j : ℕ) (h : ∏ i ∈ Finset.range j, N i ≤ C j) :
    ((j + 1) * W j) ^ (j + 2) ≤ 2 ^ (k j / 4) := by
  have hC := add_two_le_C j
  have hm := one_le_m j
  obtain ⟨B, hB⟩ : ∃ B, 8 * (C j + m j) + 16 = B := ⟨_, rfl⟩
  have hk : k j = 2 ^ 2 ^ B := by rw [k_eq, height_eq, hB]
  have hB2 : B < 2 ^ B := Nat.lt_two_pow_self
  have hBB : 3 * B + 2 ≤ 2 ^ B := by
    have : ∀ n, 5 ≤ n → 3 * n + 2 ≤ 2 ^ n := fun n hn ↦ by
      induction n, hn using Nat.le_induction with
      | base => decide
      | succ n _ ih => rw [pow_succ]; omega
    exact this B (by omega)
  have hk4 : k j / 4 = 2 ^ (2 ^ B - 2) := by
    rw [hk, show 2 ^ B = 2 ^ B - 2 + 2 by omega, pow_add]
    simp
  obtain ⟨L, hL⟩ : ∃ L, C j + (2 ^ B * m j + 2 ^ m j) + (1 + m j) + (j + 1) + (j + 1) = L :=
    ⟨_, rfl⟩
  have hW : (j + 1) * W j ≤ 2 ^ L := by
    have h1 : ∏ i ∈ Finset.range (j + 1), N i ≤ 2 ^ (C j + (2 ^ B * m j + 2 ^ m j)) := by
      rw [Finset.prod_range_succ, pow_add 2 (C j)]
      refine Nat.mul_le_mul (h.trans Nat.lt_two_pow_self.le) (le_of_eq ?_)
      rw [N, hk, pow_add, pow_mul]
    have h2 : 2 * m j ≤ 2 ^ (1 + m j) := by
      rw [pow_add]
      exact Nat.mul_le_mul (by norm_num) Nat.lt_two_pow_self.le
    have h3 : j + 1 ≤ 2 ^ (j + 1) := Nat.lt_two_pow_self.le
    calc (j + 1) * W j = (∏ i ∈ Finset.range (j + 1), N i) * (2 * m j) * (j + 1) * (j + 1) :=
          mul_comm _ _
      _ ≤ _ := by
          rw [← hL, pow_add 2 _ (j + 1), pow_add 2 _ (j + 1), pow_add 2 _ (1 + m j)]
          gcongr
  have hmB : 2 ^ m j ≤ 2 ^ B := Nat.pow_le_pow_right two_pos (by omega)
  have hL2 : L ≤ 2 ^ B * B := by
    have : 2 ^ B * (m j + 2) ≤ 2 ^ B * B := Nat.mul_le_mul le_rfl (by omega)
    rw [mul_add] at this
    omega
  have hL3 : L * (j + 2) ≤ 2 ^ (2 ^ B - 2) := by
    calc L * (j + 2) ≤ 2 ^ B * 2 ^ B * 2 ^ B :=
          Nat.mul_le_mul (hL2.trans (Nat.mul_le_mul le_rfl hB2.le)) (by omega)
      _ = 2 ^ (3 * B) := by rw [← pow_add, ← pow_add]; congr 1; ring
      _ ≤ _ := Nat.pow_le_pow_right two_pos (by omega)
  calc ((j + 1) * W j) ^ (j + 2) ≤ (2 ^ L) ^ (j + 2) := Nat.pow_le_pow_left hW _
    _ = 2 ^ (L * (j + 2)) := (pow_mul ..).symm
    _ ≤ _ := Nat.pow_le_pow_right two_pos (hk4 ▸ hL3)

/-- The product is at most the number of nodes times further factors. -/
theorem prod_le_W (j : ℕ) : ∏ i ∈ Finset.range (j + 1), N i ≤ W j := by
  have := one_le_m j
  rw [W, mul_assoc]
  exact Nat.le_mul_of_pos_right _ (by positivity)

/-- The bound is positive. -/
theorem one_le_W (j : ℕ) : 1 ≤ W j :=
  (Finset.prod_pos fun i _ ↦ N_pos i).trans_le (prod_le_W j)

private theorem self_le_pow (j n : ℕ) (hn : 0 < n) : W j ≤ ((j + 1) * W j) ^ n :=
  (Nat.le_mul_of_pos_left _ (by omega)).trans (Nat.le_self_pow hn.ne' _)

/-- The number of nodes at the previous level is at most the number of colours. -/
theorem prod_le_C (j : ℕ) : ∏ i ∈ Finset.range j, N i ≤ C j := by
  induction j with
  | zero => simpa using (by have := add_two_le_C 0; omega : 1 ≤ C 0)
  | succ j ih =>
    calc _ ≤ W j := prod_le_W j
      _ ≤ _ := self_le_pow j (j + 2) (by omega)
      _ ≤ _ := main_step j ih
      _ ≤ 2 ^ k j := Nat.pow_le_pow_right two_pos (Nat.div_le_self _ _)
      _ ≤ _ := two_pow_prev_le (j + 1)

/-- Powers of the bound are much smaller than the number of points. -/
theorem pow_W_le (j : ℕ) : ((j + 1) * W j) ^ (j + 2) ≤ s' j := main_step j (prod_le_C j)

/-- The bound is smaller than the width of the avoided slaloms. -/
theorem mul_W_le (j : ℕ) : (j + 1) * W j ≤ s' j :=
  (Nat.le_self_pow (by omega) _).trans (pow_W_le j)

/-- The place is smaller than the width of the avoided slaloms. -/
theorem lt_s' (j : ℕ) : j + 1 ≤ s' j :=
  (Nat.le_mul_of_pos_right _ (one_le_W j)).trans (mul_W_le j)

private theorem k_div (j : ℕ) : k j = 4 * (k j / 4) := by
  rw [k_eq, height_eq, show 2 ^ (8 * (C j + m j) + 16) = (2 ^ (8 * (C j + m j) + 16) - 2) + 2 by
    have : 16 < 2 ^ 16 := by norm_num
    have := Nat.pow_le_pow_right two_pos (show 16 ≤ 8 * (C j + m j) + 16 by omega)
    omega, pow_add]
  simp [mul_comm]

/-- The widths of slaloms are quotients of each other. -/
theorem s'_mul (j : ℕ) : s' j * s' j = s j := by
  rw [s', s, ← pow_add]
  congr 1
  have := k_div j
  omega

/-- The number of points is the fourth power of the smaller width. -/
theorem s'_pow (j : ℕ) : s' j ^ 4 = P j := by
  rw [s', P, ← pow_mul, mul_comm, ← k_div]

/-- The number of points is large in comparison with the width of the slaloms. -/
theorem mul_s_lt (j : ℕ) : (j + 1) * (s j + 1) < P j := by
  have h := lt_s' j
  have h2 : 2 ≤ s' j := by
    have : k j / 4 ≠ 0 := fun h ↦ (k_pos j).ne' (by rw [k_div, h])
    exact Nat.le_self_pow this 2
  rw [← s'_mul, ← s'_pow]
  nlinarith [Nat.mul_le_mul h (le_refl (s' j * s' j + 1)), Nat.mul_le_mul h2 h2,
    Nat.mul_le_mul (Nat.mul_le_mul h2 h2) (le_refl (s' j * s' j))]

/-- The number of patterns is small in comparison with the number of points. -/
theorem two_mul_m_lt_P (j : ℕ) : 2 * m j < P j := by
  have h1 : 8 * (C j + m j) + 16 < height j (prev j) := by
    rw [height_eq]
    exact Nat.lt_two_pow_self
  have h2 : height j (prev j) < k j := by
    rw [k_eq]
    exact Nat.lt_two_pow_self
  have h3 : k j < P j := Nat.lt_two_pow_self
  omega

/-- The numbers of points increase. -/
theorem P_mono : Monotone P := monotone_nat_of_le_succ fun j ↦
  calc P j ≤ C (j + 1) := two_pow_prev_le (j + 1)
    _ ≤ 8 * (C (j + 1) + m (j + 1)) + 16 := by omega
    _ ≤ height (j + 1) (prev (j + 1)) := Nat.lt_two_pow_self.le
    _ ≤ k (j + 1) := k_eq (j + 1) ▸ Nat.lt_two_pow_self.le
    _ ≤ _ := Nat.lt_two_pow_self.le

/-- Products of numbers bounded by towers of a fixed height are smaller than the number of colours
at almost all places. -/
theorem prod_le_of_tower {b : ℕ → ℕ} {a : ℕ}
    (hb : ∀ᶠ j in Filter.atTop, b j ≤ tower a (P j)) :
    ∀ᶠ j in Filter.atTop, ∏ i ∈ Finset.range j, b i ≤ C j := by
  obtain ⟨n, hn⟩ := Filter.eventually_atTop.mp hb
  let K := ∏ i ∈ Finset.range n, (b i + 1)
  have hK : 1 ≤ K := Finset.prod_pos fun i _ ↦ Nat.succ_pos _
  filter_upwards [Filter.eventually_ge_atTop (K + n + a + 5)] with j hj
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  obtain ⟨q, hq⟩ : ∃ q, 2 ^ prev (i + 1) + (i + 1) + 2 = q := ⟨_, rfl⟩
  obtain ⟨T, hTq⟩ : ∃ T, tower a q = T := ⟨_, rfl⟩
  have hT : i + 3 ≤ T := ((Nat.add_le_add_right (Nat.le_add_left (i + 1) _) 2).trans hq.le).trans
    (hTq ▸ le_tower a q)
  have hP : P i ≤ q := ((Nat.le_add_right _ _).trans (Nat.le_add_right _ _)).trans hq.le
  have h1 : ∏ l ∈ Finset.range (i + 1), b l ≤ K * T ^ (i + 1) := by
    calc _ ≤ ∏ l ∈ Finset.range (i + 1), ((if l < n then b l + 1 else 1) * T) := by
          refine Finset.prod_le_prod fun l hl ↦ ?_
          split_ifs with h
          · nlinarith
          · rw [one_mul]
            exact (hn l (by omega)).trans (hTq ▸ tower_mono_right a
              ((P_mono (by have := Finset.mem_range.mp hl; omega)).trans hP))
      _ = (∏ l ∈ Finset.range (i + 1), if l < n then b l + 1 else 1) * T ^ (i + 1) := by
          rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
      _ = _ := by
          congr 1
          rw [Finset.prod_ite, Finset.prod_const_one, mul_one]
          refine Finset.prod_congr (Finset.ext fun l ↦ ?_) fun _ _ ↦ rfl
          simp only [Finset.mem_filter, Finset.mem_range]
          omega
  calc _ ≤ K * T ^ (i + 1) := h1
    _ ≤ T * T ^ T := Nat.mul_le_mul (by omega) (Nat.pow_le_pow_right (by omega) (by omega))
    _ = T ^ (T + 1) := (pow_succ' ..).symm
    _ ≤ (2 ^ T) ^ (T + 1) := Nat.pow_le_pow_left Nat.lt_two_pow_self.le _
    _ = 2 ^ (T * (T + 1)) := (pow_mul ..).symm
    _ ≤ 2 ^ 2 ^ T := Nat.pow_le_pow_right two_pos (by
        have : ∀ n, 5 ≤ n → n * (n + 1) ≤ 2 ^ n := fun n hn ↦ by
          induction n, hn using Nat.le_induction with
          | base => decide
          | succ n hn ih => rw [pow_succ]; nlinarith
        exact this T (by omega))
    _ = tower (a + 2) q := by rw [← hTq]; rfl
    _ ≤ tower (i + 1) q := tower_mono_left (by omega) q
    _ = _ := by rw [← hq]; rfl

section Primrec

private theorem primrec_pow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow

private theorem primrec_two_pow {α : Type*} [Primcodable α] {f : α → ℕ} (h : Primrec f) :
    Primrec fun a ↦ 2 ^ f a := primrec_pow.comp (.const 2) h

private theorem primrec_tower : Primrec₂ tower :=
  (Primrec.nat_rec (f := fun p : ℕ ↦ p) (g := fun _ q ↦ 2 ^ q.2) .id
    (primrec_two_pow (Primrec.snd.comp .snd))).swap

private theorem primrec_colours : Primrec₂ colours :=
  primrec_tower.comp .fst (Primrec.nat_add.comp (Primrec.nat_add.comp (primrec_two_pow .snd) .fst)
    (.const 2))

private theorem primrec_height : Primrec₂ height :=
  primrec_two_pow (Primrec.nat_add.comp (Primrec.nat_mul.comp (.const 8)
    (Primrec.nat_add.comp primrec_colours (primrec_pow.comp primrec_colours .fst))) (.const 16))

private theorem primrec_k' : Primrec k :=
  Primrec.nat_rec₁ _ (primrec_two_pow (primrec_height.comp (Primrec.succ.comp .fst) .snd))

private theorem primrec_C' : Primrec C :=
  primrec_colours.comp .id (Primrec.nat_casesOn₁ 0 primrec_k')

private theorem primrec_m : Primrec m := primrec_pow.comp primrec_C' .id

/-- The number of labels is primitive recursive. -/
theorem primrec_N : Nat.Primrec N := Primrec.nat_iff.mp <|
  Primrec.nat_mul.comp (primrec_pow.comp primrec_k' primrec_m)
    (primrec_two_pow (primrec_two_pow primrec_m))

/-- The number of points is primitive recursive. -/
theorem primrec_P : Nat.Primrec P := Primrec.nat_iff.mp (primrec_two_pow primrec_k')

/-- The width of the slaloms in the ground model is primitive recursive. -/
theorem primrec_s : Nat.Primrec s :=
  Primrec.nat_iff.mp (primrec_two_pow (Primrec.nat_div.comp primrec_k' (.const 2)))

/-- The width of the slaloms in larger models is primitive recursive. -/
theorem primrec_s' : Nat.Primrec s' :=
  Primrec.nat_iff.mp (primrec_two_pow (Primrec.nat_div.comp primrec_k' (.const 4)))

/-- The number of patterns which are realised is primitive recursive. -/
theorem primrec_m_succ : Nat.Primrec fun j ↦ m j + 1 :=
  Primrec.nat_iff.mp (Primrec.succ.comp primrec_m)

/-- The bound for the numbers of prescribed points is primitive recursive. -/
theorem primrec_C_pow : Primrec₂ fun j n ↦ C j ^ n :=
  primrec_pow.comp (primrec_C'.comp .fst) .snd

/-- The bound for the numbers of fixed points is primitive recursive. -/
theorem primrec_free : Primrec₂ fun j n ↦ 2 * m j - 2 * C j ^ n :=
  Primrec.nat_sub.comp (Primrec.nat_mul.comp (.const 2) (primrec_m.comp .fst))
    (Primrec.nat_mul.comp (.const 2) primrec_C_pow)

end Primrec

end Num

end TopologyByExample.Forcing.CreatureQSet
