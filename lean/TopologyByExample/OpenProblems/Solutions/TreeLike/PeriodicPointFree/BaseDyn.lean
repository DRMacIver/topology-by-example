/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Defs

/-!
# Dynamics of the base map

Arithmetic of the fold (`fold_eq_iff` describes its level sets on the unit interval), the
divisibility properties of the bonding degrees, and the two dynamical facts about the base map
`gmap` that the construction uses: `e` is its only preimage of `e` (`gmap_eq_e_iff`), and `e` is
its only periodic point (`eq_e_of_iterate_gmap_eq`). Finally, the coordinates of a thread in the
fibre `E` are even multiples of `1 / N i` (`exists_nat_coord_of_mem_E`).

The varying degrees are what kill the periodic points: a periodic coordinate is a rational number
whose denominator divides `4 ^ k - 1`, and every prime factor of that number eventually divides
every bonding degree. This argument is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Fold arithmetic -/

/-- The fold is even. -/
theorem fold_neg (y : ℝ) : fold (-y) = fold y :=
  fold_eq_of_cos_eq (by rw [mul_neg, cos_neg])

/-- The fold is `2`-periodic. -/
theorem fold_add_two (y : ℝ) : fold (y + 2) = fold y :=
  fold_eq_of_cos_eq (by rw [mul_add, show π * 2 = 2 * π by ring, cos_add_two_pi])

/-- The fold vanishes at even integers. -/
theorem fold_intCast_mul_two (k : ℤ) : fold (2 * k) = 0 := by
  have : cos (π * (2 * k)) = cos (π * 0) := by
    rw [mul_zero, cos_zero, show π * (2 * k) = (k : ℝ) * (2 * π) by ring, cos_int_mul_two_pi]
  rw [fold_eq_of_cos_eq this, fold_zero]

/-- The fold equals `1` at odd integers. -/
theorem fold_two_mul_add_one (k : ℤ) : fold (2 * k + 1) = 1 := by
  have : cos (π * (2 * k + 1)) = cos (π * 1) := by
    rw [show π * (2 * k + 1) = π + (k : ℝ) * (2 * π) by ring, cos_add_int_mul_two_pi]
    simp
  rw [fold_eq_of_cos_eq this, fold_of_mem ⟨zero_le_one, le_rfl⟩]

/-- The level sets of the fold: for `s` in the unit interval, `fold y = s` iff `y` is congruent
to `s` or to `-s` modulo `2`. -/
theorem fold_eq_iff {y s : ℝ} (hs : s ∈ unitInterval) :
    fold y = s ↔ ∃ k : ℤ, y = 2 * k + s ∨ y = 2 * k - s := by
  have hcos : fold y = s ↔ cos (π * s) = cos (π * y) := by
    constructor
    · intro h
      rw [← h, cos_pi_mul_fold]
    · intro h
      rw [← fold_of_mem hs]
      exact fold_eq_of_cos_eq h.symm
  rw [hcos, cos_eq_cos_iff]
  have hπ := pi_pos.ne'
  refine exists_congr fun k ↦ or_congr ?_ ?_
  · constructor
    · intro h
      apply mul_left_cancel₀ hπ
      linear_combination h
    · intro h
      rw [h]
      ring
  · constructor
    · intro h
      apply mul_left_cancel₀ hπ
      linear_combination h
    · intro h
      rw [h]
      ring

/-- The fold vanishes exactly at the even integers. -/
theorem fold_eq_zero_iff {y : ℝ} : fold y = 0 ↔ ∃ k : ℤ, y = 2 * k := by
  rw [fold_eq_iff ⟨le_rfl, zero_le_one⟩]
  simp

/-- `fold (n * m) = 0` for an even natural number `n` and an integer `m`. -/
theorem fold_natCast_mul_intCast_of_even {n : ℕ} (hn : Even n) (m : ℤ) :
    fold (n * m) = 0 := by
  obtain ⟨r, rfl⟩ := hn
  rw [← fold_intCast_mul_two (r * m)]
  push_cast
  ring_nf

/-! ### Degrees -/

/-- The bonding degrees are positive. -/
theorem deg_pos (i : ℕ) : 0 < deg i := primorial_pos _

/-- A prime at most `i + 3` divides the degree `deg i`. -/
theorem prime_dvd_deg {p i : ℕ} (hp : p.Prime) (h : p ≤ i + 3) : p ∣ deg i :=
  hp.dvd_primorial_iff.mpr h

/-- The bonding degrees are even. -/
theorem even_deg (i : ℕ) : Even (deg i) :=
  even_iff_two_dvd.mpr (prime_dvd_deg Nat.prime_two (by omega))

/-- The bonding degrees are squarefree. -/
theorem squarefree_deg (i : ℕ) : Squarefree (deg i) := squarefree_primorial _

/-- The odd part `deg i / 2` of a bonding degree is odd. -/
theorem odd_deg_div_two (i : ℕ) : Odd (deg i / 2) := by
  rcases Nat.even_or_odd (deg i / 2) with h | h
  · exfalso
    have h4 : 2 * 2 ∣ deg i := by
      rw [← Nat.mul_div_cancel' (even_iff_two_dvd.mp (even_deg i))]
      exact Nat.mul_dvd_mul_left 2 (even_iff_two_dvd.mp h)
    exact Nat.prime_two.one_lt.ne' (Nat.isUnit_iff.mp (squarefree_deg i 2 h4))
  · exact h

/-- The bonding degrees increase for divisibility. -/
theorem deg_dvd_deg {i j : ℕ} (h : i ≤ j) : deg i ∣ deg j :=
  primorial_dvd_primorial (by omega)

/-- The total degrees are positive. -/
theorem N_pos (i : ℕ) : 0 < N i := by
  induction i with
  | zero => simp [N]
  | succ i ih => exact Nat.mul_pos ih (deg_pos i)

/-- The relative degrees are positive. -/
theorem Nrel_pos (j d : ℕ) : 0 < Nrel j d :=
  Finset.prod_pos fun _ _ ↦ deg_pos _

/-! ### Preimages of `e` -/

/-- A point of the unit interval whose double folds to `0` is `0` or `1`. -/
theorem eq_zero_or_one_of_fold_two_mul {t : ℝ} (ht : t ∈ unitInterval) (h : fold (2 * t) = 0) :
    t = 0 ∨ t = 1 := by
  obtain ⟨k, hk⟩ := fold_eq_zero_iff.mp h
  have htk : t = k := by linarith
  have h0 : (0 : ℝ) ≤ k := htk ▸ ht.1
  have h1 : (k : ℝ) ≤ 1 := htk ▸ ht.2
  have h0' : 0 ≤ k := by exact_mod_cast h0
  have h1' : k ≤ 1 := by exact_mod_cast h1
  rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl
  · left; simpa using htk
  · right; simpa using htk

/-- A thread all of whose coordinates from some level on vanish is `e`. -/
theorem eq_e_of_coord_eq_zero {x : Base} (L : ℕ) (h : ∀ j, L ≤ j → (x.val j : ℝ) = 0) :
    x = e := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change (x.val i : ℝ) = 0
  rw [coord_eq_gfold_Nrel x i L, coe_gfold, h (i + L) (by omega), mul_zero, fold_zero]

/-- The only preimage of `e` under the base map is `e`. -/
theorem gmap_eq_e_iff (x : Base) : gmap x = e ↔ x = e := by
  constructor
  · intro hx
    have h01 : ∀ i, (x.val i : ℝ) = 0 ∨ (x.val i : ℝ) = 1 := fun i ↦ by
      have := congrArg (fun y : Base ↦ (y.val i : ℝ)) hx
      simp only [gmap_apply, coe_gfold, Nat.cast_ofNat] at this
      exact eq_zero_or_one_of_fold_two_mul (x.val i).property this
    refine eq_e_of_coord_eq_zero 0 fun j _ ↦ ?_
    rw [coord_eq_gfold_Nrel x j 1, coe_gfold]
    have hev : Even (Nrel j 1) := by simpa [Nrel] using even_deg j
    rcases h01 (j + 1) with h | h
    · rw [h, mul_zero, fold_zero]
    · rw [h, mul_one]
      simpa using fold_natCast_mul_intCast_of_even hev 1
  · rintro rfl
    apply Subtype.ext
    funext i
    apply Subtype.ext
    simp [gmap_apply, e, fold_zero]

/-! ### Periodic points of the base map -/

/-- The coordinates of an iterate of the base map are folds of degree a power of `2`. -/
theorem iterate_gmap_apply (k : ℕ) (x : Base) (i : ℕ) :
    (gmap^[k] x).val i = gfold (2 ^ k) (x.val i) := by
  induction k with
  | zero =>
    apply Subtype.ext
    simp [fold_of_mem (x.val i).property]
  | succ k ih =>
    rw [Function.iterate_succ_apply', gmap_apply, ih, gfold_comp, pow_succ']

/-- If every prime factor of `a` divides `b`, then `a` divides `b ^ a`. -/
theorem dvd_pow_self_of_prime_dvd {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0)
    (h : ∀ p, p.Prime → p ∣ a → p ∣ b) : a ∣ b ^ a := by
  rw [← Nat.factorization_le_iff_dvd ha (pow_ne_zero _ hb)]
  intro p
  rw [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul]
  by_cases hp : p.Prime
  · by_cases hpa : p ∣ a
    · have h1 : 1 ≤ b.factorization p := hp.factorization_pos_of_dvd hb (h p hp hpa)
      have h2 : a.factorization p < a := Nat.factorization_lt p ha
      nlinarith
    · simp [Nat.factorization_eq_zero_of_not_dvd hpa]
  · simp [Nat.factorization_eq_zero_of_not_prime a hp]

/-- A power of a bonding degree divides the relative degree over as many levels. -/
theorem deg_pow_dvd_Nrel (j d : ℕ) : deg j ^ d ∣ Nrel j d := by
  have : deg j ^ d = ∏ _l ∈ Finset.range d, deg j := by simp
  rw [this, Nrel]
  exact Finset.prod_dvd_prod_of_dvd _ _ fun l _ ↦ deg_dvd_deg (Nat.le_add_right j l)

/-- Above level `4 ^ k`, the number `4 ^ k - 1` divides the relative degree over `4 ^ k - 1`
levels. -/
theorem four_pow_sub_one_dvd_Nrel {k j : ℕ} (hk : 0 < k) (hj : 4 ^ k ≤ j) :
    4 ^ k - 1 ∣ Nrel j (4 ^ k - 1) := by
  have hQ : 4 ^ k - 1 ≠ 0 := by
    have : 4 ≤ 4 ^ k := by
      calc 4 = 4 ^ 1 := by norm_num
        _ ≤ 4 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    omega
  refine (dvd_pow_self_of_prime_dvd hQ (deg_pos j).ne' fun p hp hpQ ↦ ?_).trans
    (deg_pow_dvd_Nrel j _)
  exact prime_dvd_deg hp (by have := Nat.le_of_dvd (Nat.pos_of_ne_zero hQ) hpQ; omega)

/-- A point of the unit interval fixed by the fold of degree `2 ^ k` is an even integer
divided by `4 ^ k - 1`. -/
theorem exists_mul_eq_of_fold_two_pow {k : ℕ} {t : ℝ} (ht : t ∈ unitInterval)
    (h : fold (2 ^ k * t) = t) : ∃ m : ℤ, ((4 ^ k - 1 : ℕ) : ℝ) * t = 2 * m := by
  have hcast : ((4 ^ k - 1 : ℕ) : ℝ) = (2 ^ k + 1) * (2 ^ k - 1) := by
    rw [Nat.cast_sub (Nat.one_le_pow _ _ (by norm_num))]
    push_cast
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, ← pow_mul, mul_comm 2 k, pow_mul]
    ring
  obtain ⟨m, hm | hm⟩ := (fold_eq_iff ht).mp h
  · refine ⟨m * (2 ^ k + 1), ?_⟩
    rw [hcast]
    push_cast
    linear_combination (2 ^ k + 1 : ℝ) * hm
  · refine ⟨m * (2 ^ k - 1), ?_⟩
    rw [hcast]
    push_cast
    linear_combination (2 ^ k - 1 : ℝ) * hm

/-- The base map has `e` as its only periodic point. -/
theorem eq_e_of_iterate_gmap_eq {k : ℕ} (hk : 0 < k) {x : Base} (hx : gmap^[k] x = x) :
    x = e := by
  have hfix : ∀ i, fold (2 ^ k * (x.val i : ℝ)) = x.val i := fun i ↦ by
    have := congrArg (fun y : Base ↦ (y.val i : ℝ)) hx
    simpa [iterate_gmap_apply] using this
  refine eq_e_of_coord_eq_zero (4 ^ k) fun j hj ↦ ?_
  obtain ⟨c, hc⟩ := four_pow_sub_one_dvd_Nrel hk hj
  obtain ⟨m, hm⟩ := exists_mul_eq_of_fold_two_pow (x.val (j + (4 ^ k - 1))).property
    (hfix _)
  rw [coord_eq_gfold_Nrel x j (4 ^ k - 1), coe_gfold, hc, Nat.cast_mul, mul_comm _ (c : ℝ),
    mul_assoc, hm, ← fold_intCast_mul_two (c * m)]
  push_cast
  ring_nf

/-! ### The fibre `E` -/

/-- The coordinates of a thread of `E` are even multiples of the reciprocal total degree. -/
theorem exists_nat_coord_of_mem_E {x : Base} (hx : x ∈ E) (i : ℕ) :
    ∃ J : ℕ, 2 * J ≤ N i ∧ (x.val i : ℝ) = 2 * J / N i := by
  have h0 : fold (N i * (x.val i : ℝ)) = 0 := by
    have := congrArg Subtype.val (coord_zero_eq_gfold x i)
    rw [coe_gfold] at this
    rw [← this]
    exact hx
  obtain ⟨k, hk⟩ := fold_eq_zero_iff.mp h0
  have hN : (0 : ℝ) < N i := by exact_mod_cast N_pos i
  have ht0 := (x.val i).property.1
  have ht1 := (x.val i).property.2
  have hk0 : (0 : ℝ) ≤ k := by nlinarith
  have hk0' : 0 ≤ k := by exact_mod_cast hk0
  refine ⟨k.toNat, ?_, ?_⟩
  · have : (2 * k.toNat : ℝ) ≤ N i := by
      rw [show ((k.toNat : ℕ) : ℝ) = (k : ℝ) by exact_mod_cast Int.toNat_of_nonneg hk0']
      nlinarith
    exact_mod_cast this
  · rw [show ((k.toNat : ℕ) : ℝ) = (k : ℝ) by exact_mod_cast Int.toNat_of_nonneg hk0',
      eq_div_iff hN.ne']
    linarith

/-- A thread of `E` other than `e` has a nonzero coordinate at some positive level. -/
theorem exists_coord_succ_ne_zero {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 := by
  by_contra h
  push Not at h
  refine hne (eq_e_of_coord_eq_zero 0 fun j _ ↦ ?_)
  rcases j with _ | ℓ
  · exact hx
  · exact h ℓ

open Classical in
/-- The depth of a thread: the last level `d` such that the coordinates at levels `0, …, d`
all vanish (defined as `0` when there is no nonzero coordinate). -/
def depth (x : Base) : ℕ :=
  if h : ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 then Nat.find h else 0

/-- The coordinates of a thread of `E` vanish up to its depth. -/
theorem coord_eq_zero_of_le_depth {x : Base} (hx : x ∈ E) (hne : x ≠ e) {ℓ : ℕ}
    (hℓ : ℓ ≤ depth x) : (x.val ℓ : ℝ) = 0 := by
  have h := exists_coord_succ_ne_zero hx hne
  rcases ℓ with _ | ℓ
  · exact hx
  · simp only [depth, h, ↓reduceDIte] at hℓ
    have := Nat.find_min h (show ℓ < Nat.find h by omega)
    push Not at this
    exact this

/-- The coordinate of a thread of `E ∖ {e}` just above its depth is positive. -/
theorem coord_depth_succ_pos {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    0 < (x.val (depth x + 1) : ℝ) := by
  have h := exists_coord_succ_ne_zero hx hne
  have hspec := Nat.find_spec h
  simp only [depth, h, ↓reduceDIte]
  exact lt_of_le_of_ne (x.val _).property.1 (Ne.symm hspec)

end TopologyByExample.TreeLike.PeriodicPointFree
