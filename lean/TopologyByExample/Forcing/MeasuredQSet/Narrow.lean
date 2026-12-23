/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Numbers
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Narrow widths

A width `f` is narrow if `f j ≤ 2 ^ L` for some `L ≤ Num.k j ^ (e / (e + 1))`, for almost all `j`
and some exponent `e` which does not depend on `j`. We show that the narrow widths are closed under
products and under powers with polynomial exponents, and that the number of nodes and the inverse
of the threshold for small measures are narrow. So one choice of the numbers `Num.C`, `patt` and
`Num.k` serves for all estimates in the preservation theorems for the measured creatures.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open CreatureQSet Filter

/-- The logarithm of the width is at most the power of `Num.k j` with the exponent
`e / (e + 1)`. -/
def NarrowAt (e j w : ℕ) : Prop := ∃ L, w ≤ 2 ^ L ∧ L ^ (e + 1) ≤ Num.k j ^ e

/-- The width is narrow at almost all places, with a fixed exponent. -/
def Narrow (f : ℕ → ℕ) : Prop := ∃ e, ∀ᶠ j in atTop, NarrowAt e j (f j)

variable {f g : ℕ → ℕ}

/-- The logarithm of the number of points grows faster than all polynomials in the place. -/
theorem eventually_pow_le_k (t : ℕ) : ∀ᶠ j in atTop, (j + 2) ^ t ≤ Num.k j := by
  filter_upwards [eventually_ge_atTop t] with j hj
  have h3 : j + 2 ≤ Num.C j := Num.add_two_le_C j
  calc (j + 2) ^ t ≤ Num.C j ^ (Num.C j) := 
        (Nat.pow_le_pow_left h3 t).trans (Nat.pow_le_pow_right (by omega) (by omega))
    _ ≤ (2 ^ Num.C j) ^ Num.C j := Nat.pow_le_pow_left Nat.lt_two_pow_self.le _
    _ = 2 ^ (Num.C j * Num.C j) := (pow_mul ..).symm
    _ ≤ Num.k j := by
        rw [Num.k_eq]
        refine Nat.pow_le_pow_right two_pos ?_
        change _ ≤ 2 ^ (8 * (Num.C j + Num.m j) + 16)
        calc _ ≤ 2 ^ Num.C j * 2 ^ Num.C j :=
              Nat.mul_le_mul Nat.lt_two_pow_self.le Nat.lt_two_pow_self.le
          _ = 2 ^ (Num.C j + Num.C j) := (pow_add ..).symm
          _ ≤ _ := Nat.pow_le_pow_right two_pos (by omega)

/-- Smaller widths are narrow. -/
theorem Narrow.mono (hg : Narrow g) (h : ∀ᶠ j in atTop, f j ≤ g j) : Narrow f := by
  obtain ⟨e, he⟩ := hg
  refine ⟨e, (he.and h).mono fun j ⟨⟨L, h1, h2⟩, h3⟩ ↦ ⟨L, h3.trans h1, h2⟩⟩

/-- The exponent may be increased. -/
theorem NarrowAt.mono {e e' j w : ℕ} (h : NarrowAt e j w) (he : e ≤ e') : NarrowAt e' j w := by
  obtain ⟨L, h1, h2⟩ := h
  refine ⟨L, h1, ?_⟩
  have hk := Num.k_pos j
  have hL : L ≤ Num.k j := by
    by_contra hc
    have h3 : Num.k j ^ (e + 1) < L ^ (e + 1) := Nat.pow_lt_pow_left (not_le.mp hc) (by omega)
    have h4 : Num.k j ^ e ≤ Num.k j ^ (e + 1) := Nat.pow_le_pow_right hk (Nat.le_succ e)
    omega
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le he
  calc L ^ (e + i + 1) = L ^ (e + 1) * L ^ i := by ring
    _ ≤ Num.k j ^ e * Num.k j ^ i := Nat.mul_le_mul h2 (Nat.pow_le_pow_left hL i)
    _ = _ := (pow_add ..).symm

/-- **Powers with polynomial exponents of narrow widths are narrow.** -/
theorem Narrow.pow (hf : Narrow f) (t : ℕ) : Narrow fun j ↦ f j ^ (j + 2) ^ t := by
  obtain ⟨e, he⟩ := hf
  refine ⟨2 * e + 1, ?_⟩
  filter_upwards [he, eventually_pow_le_k (t * (2 * e + 2))] with j ⟨L, h1, h2⟩ hk
  refine ⟨L * (j + 2) ^ t, ?_, ?_⟩
  · rw [pow_mul]
    exact Nat.pow_le_pow_left h1 _
  · calc (L * (j + 2) ^ t) ^ (2 * e + 1 + 1) =
          (L ^ (e + 1)) ^ 2 * (j + 2) ^ (t * (2 * e + 2)) := by
          rw [mul_pow, ← pow_mul, ← pow_mul]
          congr 2
          ring
      _ ≤ (Num.k j ^ e) ^ 2 * Num.k j := Nat.mul_le_mul (Nat.pow_le_pow_left h2 2) hk
      _ = _ := by ring

/-- Products of narrow widths are narrow. -/
theorem Narrow.mul (hf : Narrow f) (hg : Narrow g) : Narrow fun j ↦ f j * g j := by
  obtain ⟨e, he⟩ := hf
  obtain ⟨e', he'⟩ := hg
  have h : Narrow fun j ↦ max (f j) (g j) := by
    refine ⟨max e e', ?_⟩
    filter_upwards [he, he'] with j h h'
    rcases max_choice (f j) (g j) with hm | hm <;> rw [hm]
    exacts [h.mono (le_max_left _ _), h'.mono (le_max_right _ _)]
  refine (h.pow 1).mono (.of_forall fun j ↦ ?_)
  rcases Nat.eq_zero_or_pos (max (f j) (g j)) with h0 | h0
  · have : f j = 0 := by omega
    rw [this, zero_mul]
    exact Nat.zero_le _
  · calc f j * g j ≤ max (f j) (g j) * max (f j) (g j) :=
          Nat.mul_le_mul (le_max_left _ _) (le_max_right _ _)
      _ = max (f j) (g j) ^ 2 := (sq _).symm
      _ ≤ _ := Nat.pow_le_pow_right h0 (by rw [pow_one]; omega)

/-- Polynomials, and exponentials of polynomials, are narrow. -/
theorem narrow_two_pow (t : ℕ) : Narrow fun j ↦ 2 ^ (j + 2) ^ t := by
  refine ⟨1, (eventually_pow_le_k (t * 2)).mono fun j hj ↦ ⟨_, le_rfl, ?_⟩⟩
  rwa [← pow_mul, pow_one]

/-- Sums of narrow widths are narrow. -/
theorem Narrow.add (hf : Narrow f) (hg : Narrow g) : Narrow fun j ↦ f j + g j := by
  have h1 {f : ℕ → ℕ} (hf : Narrow f) : Narrow fun j ↦ f j + 1 := by
    obtain ⟨e, he⟩ := hf
    refine Narrow.mono (g := fun j ↦ 2 ^ (j + 2) ^ 1 * max (f j) 1) ((narrow_two_pow 1).mul
      ⟨e, he.mono fun j ⟨L, h1, h2⟩ ↦ ⟨L, max_le h1 Nat.one_le_two_pow, h2⟩⟩)
      (.of_forall fun j ↦ ?_)
    have : 2 ≤ 2 ^ (j + 2) ^ 1 := Nat.le_self_pow (by positivity) 2
    have := Nat.mul_le_mul_right (max (f j) 1) this
    change f j + 1 ≤ _
    omega
  exact ((h1 hf).mul (h1 hg)).mono (.of_forall fun j ↦ by nlinarith [Nat.zero_le (f j * g j)])

/-- **The number of nodes is narrow.** -/
theorem narrow_nodes : Narrow nodes := by
  refine ⟨1, .of_forall fun j ↦ ?_⟩
  obtain ⟨L, hL, h1, h2⟩ := exists_log_nodes j
  refine ⟨L, (Nat.le_mul_of_pos_left _ (Nat.succ_pos _)).trans h1, ?_⟩
  rw [pow_one]
  exact (Nat.pow_le_pow_right (by omega) (by omega)).trans (h2.trans (Nat.div_le_self _ _))

/-- The threshold `2 ^ √k` for small measures is narrow. -/
theorem narrow_two_pow_sqrt : Narrow fun j ↦ 2 ^ (Num.k j).sqrt :=
  ⟨1, .of_forall fun j ↦ ⟨_, le_rfl, by rw [pow_one, sq]; exact Nat.sqrt_le _⟩⟩

/-- The threshold for small measures is larger than all exponentials of polynomials. -/
theorem eventually_le_sqrt (t : ℕ) : ∀ᶠ j in atTop, (j + 2) ^ t ≤ (Num.k j).sqrt := by
  filter_upwards [eventually_pow_le_k (t * 2)] with j hj
  rwa [Nat.le_sqrt, ← sq, ← pow_mul]

/-- **Narrow widths are small in comparison with the slaloms avoided in larger models.** -/
theorem Narrow.eventually_pow_le (hf : Narrow f) (t : ℕ) :
    ∀ᶠ j in atTop, f j ^ (j + 2) ^ t ≤ Num.s' j := by
  obtain ⟨e, he⟩ := hf.pow t
  filter_upwards [he, eventually_pow_le_k (3 * (e + 1))] with j ⟨L, h1, h2⟩ hk
  refine h1.trans (Nat.pow_le_pow_right two_pos ?_)
  rw [Nat.le_div_iff_mul_le (by norm_num)]
  by_contra hc
  have h3 := Nat.pow_lt_pow_left (not_le.mp hc) (Nat.succ_ne_zero e)
  have h4 : 4 ^ (e + 1) ≤ Num.k j := by
    refine le_trans ?_ hk
    rw [pow_mul]
    refine Nat.pow_le_pow_left ?_ _
    calc 4 ≤ 2 ^ 3 := by norm_num
      _ ≤ _ := Nat.pow_le_pow_left (by omega) 3
  have h5 : (L * 4) ^ (e + 1) ≤ Num.k j ^ (e + 1) := by
    rw [mul_pow, pow_succ (Num.k j)]
    exact Nat.mul_le_mul h2 h4
  exact absurd h3 (not_lt.mpr h5)

/-- **Unions of narrow slaloms of increasing exponents.** For countably many narrow widths, the
sum of the first `h j` of them is at most the width of the slaloms avoided in larger models, if `h`
tends to infinity slowly. -/
theorem exists_slow {F : ℕ → ℕ → ℕ} (hF : ∀ n, Narrow (F n)) :
    ∃ h : ℕ → ℕ, Monotone h ∧ Tendsto h atTop atTop ∧
      ∀ᶠ j in atTop, ∑ n ∈ Finset.range (h j), F n j ≤ Num.s' j := by
  have key (n : ℕ) : ∀ᶠ j in atTop, ∑ i ∈ Finset.range n, F i j ≤ Num.s' j := by
    have : Narrow fun j ↦ ∑ i ∈ Finset.range n, F i j := by
      induction n with
      | zero => exact (narrow_two_pow 0).mono (.of_forall fun j ↦ by simp)
      | succ n ih =>
        simp only [Finset.sum_range_succ]
        exact ih.add (hF n)
    simpa using this.eventually_pow_le 0
  choose a ha using fun n ↦ eventually_atTop.mp (key n)
  classical
  let h (j : ℕ) : ℕ := Nat.findGreatest (fun n ↦ ∀ i ≤ n, a i ≤ j) j
  refine ⟨h, fun i j hij ↦ ?_, tendsto_atTop.mpr fun n ↦ ?_, ?_⟩
  · refine Nat.findGreatest_mono (fun n hn l hl ↦ (hn l hl).trans hij) hij
  · filter_upwards [eventually_ge_atTop (max n (∑ i ∈ Finset.range (n + 1), a i))] with j hj
    refine Nat.le_findGreatest ((le_max_left _ _).trans hj) fun i hi ↦ ?_
    exact (Finset.single_le_sum (f := a) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_range.mpr (by omega))).trans ((le_max_right _ _).trans hj)
  · filter_upwards [eventually_ge_atTop (a 0)] with j hj
    exact ha _ _ (Nat.findGreatest_spec (P := fun n ↦ ∀ i ≤ n, a i ≤ j) (Nat.zero_le j)
      (fun i hi ↦ (Nat.le_zero.mp hi) ▸ hj) _ le_rfl)

/-! ### The estimates in the preservation theorems -/

/-- Narrow widths are smaller than all widths of which some power exceeds the number of points. -/
theorem Narrow.eventually_le {c : ℕ → ℕ} (hf : Narrow f) {i : ℕ}
    (hc : ∀ᶠ j in atTop, Num.P j ≤ c j ^ i) : ∀ᶠ j in atTop, f j ≤ c j := by
  filter_upwards [hf.eventually_pow_le 1, hc, eventually_ge_atTop i] with j h1 h2 hij
  by_contra h
  have h3 : c j ^ i ≤ f j ^ i := Nat.pow_le_pow_left (not_le.mp h).le i
  have h4 : f j ^ i ≤ f j ^ (j + 2) ^ 1 := Nat.pow_le_pow_right (by omega) (by rw [pow_one]; omega)
  have h5 := Num.mul_s_lt j
  have h6 : Num.s' j ≤ Num.s j := Num.s'_mul j ▸ Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _)
  have h7 : Num.s j + 1 ≤ (j + 1) * (Num.s j + 1) := Nat.le_mul_of_pos_left _ (Nat.succ_pos j)
  omega

/-- **Fixed points of all possible prunings.** At the place `j` there are at most
`nodes j * patt j` fixed points in one tree. The number of trees which depend on `2 * j + 2`
entries from `(j + 1) * (m + 1)` sets of the narrow size `f j`, and on `j + 4` further numbers
below `j + 2`, is narrow, too. -/
theorem Narrow.fixed_points (hf : Narrow f) (m : ℕ) : Narrow fun j ↦
    nodes j * patt j * (j + 2) ^ (j + 4) * ((j + 1) * (m + 1) * f j) ^ (2 * j + 2) := by
  have hj : Narrow fun j ↦ j + 2 :=
    (narrow_two_pow 1).mono (.of_forall fun j ↦ by rw [pow_one]; exact Nat.lt_two_pow_self.le)
  have hm : Narrow fun _ ↦ m + 1 := by
    refine (narrow_two_pow 1).mono ?_
    filter_upwards [eventually_ge_atTop m] with j h
    rw [pow_one]
    exact (by omega : m + 1 ≤ j + 2).trans Nat.lt_two_pow_self.le
  have hp : Narrow patt := narrow_nodes.mono (.of_forall fun j ↦ by
    have h1 := one_le_nodes j
    have h2 : 0 < (∏ i ∈ Finset.range (j + 1), labels i) * (j + 1) :=
      Nat.pos_of_ne_zero fun h ↦ by
        rw [nodes, mul_right_comm, h, zero_mul] at h1
        omega
    rw [nodes, mul_right_comm]
    exact Nat.le_mul_of_pos_left _ h2)
  have h1 := (hj.pow 2).mul (((hj.mul hm).mul (hf.add (narrow_two_pow 0))).pow 2)
  refine ((narrow_nodes.mul hp).mul h1).mono (.of_forall fun j ↦ ?_)
  rw [mul_assoc (nodes j * patt j)]
  refine Nat.mul_le_mul_left _ (Nat.mul_le_mul ?_ ?_)
  · exact Nat.pow_le_pow_right (by omega) (by nlinarith)
  · have h2 : 1 ≤ (j + 2) * (m + 1) * (f j + 2 ^ (j + 2) ^ 0) := Nat.mul_pos (by positivity)
      (Nat.add_pos_right _ (Nat.two_pow_pos _))
    have h3 : (j + 1) * (m + 1) * f j ≤ (j + 2) * (m + 1) * (f j + 2 ^ (j + 2) ^ 0) :=
      Nat.mul_le_mul (Nat.mul_le_mul_right _ (by omega)) (Nat.le_add_right _ _)
    exact (Nat.pow_le_pow_left h3 _).trans (Nat.pow_le_pow_right h2 (by nlinarith))

/-- **Strings which have a large measure above some node.** Their number is narrow if the measure
is at least `2 ^ (-√k)`. -/
theorem Narrow.large_measure (hf : Narrow f) :
    Narrow fun j ↦ (j + 2) * nodes j * f j * 2 ^ (Num.k j).sqrt :=
  (((((narrow_two_pow 1).mono (.of_forall fun j ↦ by
    rw [pow_one]
    exact Nat.lt_two_pow_self.le)).mul narrow_nodes).mul hf).mul narrow_two_pow_sqrt)

/-- **Colouring by sets of points.** There are at least as many colours as sequences of `n`-tuples
of sets of points at the smaller places. -/
theorem eventually_prod_sets_le (n : ℕ) :
    ∀ᶠ j in atTop, ∏ i ∈ Finset.range j, (2 ^ Num.P i) ^ n ≤ Num.C j := by
  refine Num.prod_le_of_tower (a := 2) ?_
  filter_upwards [eventually_ge_atTop n] with j hj
  rw [← pow_mul]
  refine Nat.pow_le_pow_right two_pos ?_
  have h1 : ∀ x : ℕ, 4 ≤ x → x * x ≤ 2 ^ x := fun x hx ↦ by
    induction x, hx using Nat.le_induction with
    | base => norm_num
    | succ x hx ih => rw [pow_succ]; nlinarith
  have h2 := Num.mul_s_lt j
  have h3 := Num.lt_s' j
  have h4 : Num.s' j ≤ Num.s j := Num.s'_mul j ▸ Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _)
  have h5 : 2 ≤ Num.P j := by nlinarith
  by_cases h6 : 4 ≤ Num.P j
  · refine le_trans (Nat.mul_le_mul_left _ ?_) (h1 _ h6)
    nlinarith
  · have : Num.k j < Num.P j := Nat.lt_two_pow_self
    have h7 := Num.s'_pow j
    have h8 : 1 < Num.s' j := by
      by_contra h
      have : Num.s' j = 1 := by omega
      rw [this] at h7
      omega
    have : 2 ^ 4 ≤ Num.s' j ^ 4 := Nat.pow_le_pow_left h8 4
    omega

end TopologyByExample.Forcing.MeasuredQSet
