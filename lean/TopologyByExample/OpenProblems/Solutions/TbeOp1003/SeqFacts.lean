/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.Gadget
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.Data.Int.Interval
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Data.Nat.Prime.Basic

/-!
# Gadget sequences: digit counting and existence

Basic facts about gadget sequences. The radices `ρ j` and their partial products `M j` are
positive; the index digit `dig j x` of a real `x` is its digit in slot `j` of the mixed-radix
expansion, namely `⌊x * M (j + 1)⌋ mod ρ j`. Consequently, for a unit interval `[n, n + 1)` and
prescribed sets `K j` of allowed digits from slot `m` on, the cells of width `w J` met by the
reals of the interval whose digits are allowed are at most `M m * ∏ i ∈ [m, J + 2), #K i` in
number. Finally, gadget sequences exist with radices bounded below by any prescribed sequence:
the moduli are distinct primes at least `2 ^ (j + 2)` and the thresholds are `p / 2 ^ (j + 1) + 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

namespace GadgetSeq

/-- The radices are positive. -/
theorem ρ_pos (s : GadgetSeq) (j : ℕ) : 0 < s.ρ j := (s.gad j).R_pos

/-- The partial products of the radices are positive. -/
theorem M_pos (s : GadgetSeq) (j : ℕ) : 0 < s.M j :=
  Finset.prod_pos fun i _ => s.ρ_pos i

/-- The partial products satisfy `M (j + 1) = M j * ρ j`. -/
theorem M_succ (s : GadgetSeq) (j : ℕ) : s.M (j + 1) = s.M j * s.ρ j :=
  Finset.prod_range_succ _ _

/-- Dividing by `w j` is multiplying by `M (j + 2)`. -/
theorem div_w (s : GadgetSeq) (j : ℕ) (x : ℝ) : x / s.w j = x * s.M (j + 2) := by
  simp [w, div_eq_mul_inv]

/-- Truncating the expansion one slot earlier: `⌊x * M (t + 1)⌋ / ρ t = ⌊x * M t⌋`. -/
theorem floor_M_succ_div (s : GadgetSeq) (t : ℕ) (x : ℝ) :
    ⌊x * s.M (t + 1)⌋ / (s.ρ t : ℤ) = ⌊x * s.M t⌋ := by
  rw [s.M_succ, Nat.cast_mul, ← mul_assoc]
  exact Int.mul_natCast_floor_div_cancel (s.ρ_pos t).ne' _

/-- The index digit of gadget `j` is the digit of slot `j`. -/
theorem dig_eq (s : GadgetSeq) (j : ℕ) (x : ℝ) :
    (s.dig j x : ℤ) = ⌊x * s.M (j + 1)⌋ % (s.ρ j : ℤ) := by
  have hW : (s.gad j).W = s.ρ (j + 1) := (s.chain j).symm
  have h : ⌊x / s.w j⌋ / ((s.gad j).W : ℤ) = ⌊x * s.M (j + 1)⌋ := by
    rw [hW, s.div_w]; exact s.floor_M_succ_div (j + 1) x
  simp only [dig, Gadget.idx, h]
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast (s.ρ_pos j).ne'))

/-- One more slot of the expansion: `⌊x * M (t + 1)⌋ = ⌊x * M t⌋ * ρ t + dig t x`. -/
theorem floor_M_succ (s : GadgetSeq) (t : ℕ) (x : ℝ) :
    ⌊x * s.M (t + 1)⌋ = ⌊x * s.M t⌋ * (s.ρ t : ℤ) + (s.dig t x : ℤ) := by
  rw [s.dig_eq, ← s.floor_M_succ_div t x]
  exact (Int.ediv_mul_add_emod _ _).symm

/-- On a unit interval, `⌊x * M m⌋` takes at most `M m` values. -/
theorem card_base (s : GadgetSeq) (m : ℕ) (n : ℤ) :
    ∃ F : Finset ℤ, F.card ≤ s.M m ∧ ∀ x ∈ Ico (n : ℝ) (n + 1), ⌊x * s.M m⌋ ∈ F := by
  refine ⟨Finset.Ico (n * s.M m) ((n + 1) * s.M m), ?_, ?_⟩
  · rw [Int.card_Ico]
    have : (n + 1) * (s.M m : ℤ) - n * s.M m = s.M m := by ring
    rw [this, Int.toNat_natCast]
  · intro x ⟨h1, h2⟩
    have hM : (0 : ℝ) < s.M m := by exact_mod_cast s.M_pos m
    rw [Finset.mem_Ico, Int.le_floor, Int.floor_lt]
    push_cast
    constructor
    · exact mul_le_mul_of_nonneg_right h1 hM.le
    · exact mul_lt_mul_of_pos_right h2 hM

/-- Counting cells with prescribed digits: on a unit interval, the reals whose digits from slot
`m` on are allowed meet at most `M m * ∏ i ∈ [m, J + 2), #K i` cells of width `w J`. -/
theorem card_cells_le (s : GadgetSeq) (m : ℕ) (K : ℕ → Finset ℕ) (n : ℤ) (J : ℕ) :
    ∃ F : Finset ℤ, F.card ≤ s.M m * ∏ i ∈ Finset.Ico m (J + 2), (K i).card ∧
      ∀ x ∈ Ico (n : ℝ) (n + 1), (∀ j ≥ m, s.dig j x ∈ K j) → ⌊x / s.w J⌋ ∈ F := by
  simp_rw [s.div_w]
  rcases le_or_gt m (J + 2) with hle | hlt
  · obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hle
    rw [hk]
    clear hk hle
    induction k with
    | zero =>
      obtain ⟨F, hF, hmem⟩ := s.card_base m n
      exact ⟨F, by simpa using hF, fun x hx _ => hmem x hx⟩
    | succ k ih =>
      obtain ⟨F, hF, hmem⟩ := ih
      refine ⟨(F ×ˢ (K (m + k)).image (fun a : ℕ => (a : ℤ))).image
        (fun p => p.1 * (s.ρ (m + k) : ℤ) + p.2), ?_, ?_⟩
      · rw [← add_assoc, Finset.prod_Ico_succ_top (by omega), ← mul_assoc]
        calc _ ≤ (F ×ˢ (K (m + k)).image (fun a : ℕ => (a : ℤ))).card := Finset.card_image_le
          _ = F.card * ((K (m + k)).image (fun a : ℕ => (a : ℤ))).card := Finset.card_product _ _
          _ ≤ F.card * (K (m + k)).card := Nat.mul_le_mul_left _ Finset.card_image_le
          _ ≤ _ := Nat.mul_le_mul_right _ hF
      · intro x hx hK
        rw [← add_assoc, s.floor_M_succ]
        exact Finset.mem_image.2 ⟨(⌊x * s.M (m + k)⌋, s.dig (m + k) x),
          Finset.mem_product.2 ⟨hmem x hx hK,
            Finset.mem_image.2 ⟨_, hK (m + k) (by omega), rfl⟩⟩, rfl⟩
  · rw [Finset.Ico_eq_empty (by omega), Finset.prod_empty, mul_one]
    suffices H : ∀ k t, t + k = m →
        ∃ F : Finset ℤ, F.card ≤ s.M m ∧ ∀ x ∈ Ico (n : ℝ) (n + 1), ⌊x * s.M t⌋ ∈ F by
      obtain ⟨F, hF, hmem⟩ := H (m - (J + 2)) (J + 2) (by omega)
      exact ⟨F, hF, fun x hx _ => hmem x hx⟩
    intro k
    induction k with
    | zero =>
      intro t ht
      subst ht
      exact s.card_base t n
    | succ k ih =>
      intro t ht
      obtain ⟨F, hF, hmem⟩ := ih (t + 1) (by omega)
      refine ⟨F.image (· / (s.ρ t : ℤ)), Finset.card_image_le.trans hF, fun x hx => ?_⟩
      rw [← s.floor_M_succ_div]
      exact Finset.mem_image_of_mem _ (hmem x hx)

/-! ### Existence -/

/-- The `q`-th prime at least `2 ^ (j + 2)`: the moduli of gadget `j`. -/
noncomputable def primeSeq (j q : ℕ) : ℕ := Nat.nth (fun n => n.Prime ∧ 2 ^ (j + 2) ≤ n) q

/-- There are infinitely many primes at least `2 ^ (j + 2)`. -/
theorem primeSeq_infinite (j : ℕ) :
    {n | n.Prime ∧ 2 ^ (j + 2) ≤ n}.Infinite := by
  refine Set.infinite_of_forall_exists_gt fun a => ?_
  obtain ⟨p, hp, hpp⟩ := Nat.exists_infinite_primes (max (a + 1) (2 ^ (j + 2)))
  exact ⟨p, ⟨hpp, le_trans (le_max_right _ _) hp⟩, lt_of_lt_of_le (by omega) hp⟩

/-- The `q`-th modulus of gadget `j` is a prime at least `2 ^ (j + 2)`. -/
theorem primeSeq_spec (j q : ℕ) : (primeSeq j q).Prime ∧ 2 ^ (j + 2) ≤ primeSeq j q :=
  Nat.nth_mem_of_infinite (primeSeq_infinite j) q

/-- The moduli of gadget `j` are distinct. -/
theorem primeSeq_injective (j : ℕ) : Function.Injective (primeSeq j) :=
  (Nat.nth_strictMono (primeSeq_infinite j)).injective

/-- The thresholds of gadget `j`. -/
def thr (p j : ℕ) : ℕ := p / 2 ^ (j + 1) + 1

/-- The buffer radix of gadget `j` over an index radix `r`. -/
def bufR (L : ℕ → ℕ) (j r : ℕ) : ℕ := max ((j + 1) * r) (L (j + 1) + 1)

/-- The product of the first `r` moduli of gadget `j`. -/
noncomputable def radS (j r : ℕ) : ℕ := ∏ q ∈ Finset.range r, primeSeq j q

/-- The index radices of the constructed gadget sequence. -/
noncomputable def radR (L : ℕ → ℕ) : ℕ → ℕ
  | 0 => L 0 + 1
  | j + 1 => bufR L j (radR L j) * radS j (radR L j)

/-- The product of moduli is positive. -/
theorem radS_pos (j r : ℕ) : 0 < radS j r :=
  Finset.prod_pos fun q _ => (primeSeq_spec j q).1.pos

/-- The buffer radix is positive. -/
theorem bufR_pos (L : ℕ → ℕ) (j r : ℕ) : 0 < bufR L j r :=
  lt_of_lt_of_le (Nat.succ_pos _) (le_max_right _ _)

/-- The index radices exceed the prescribed bounds. -/
theorem le_radR (L : ℕ → ℕ) (j : ℕ) : L j < radR L j := by
  cases j with
  | zero => exact Nat.lt_succ_self _
  | succ j =>
    calc L (j + 1) < bufR L j (radR L j) := Nat.lt_of_succ_le (le_max_right _ _)
      _ ≤ _ := Nat.le_mul_of_pos_right _ (radS_pos _ _)

/-- Arithmetic for the thresholds, in the naturals. -/
theorem thr_arith (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) :
    p ≤ 2 ^ (j + 2) * (p / 2 ^ (j + 1)) ∧ 2 ^ j * (p / 2 ^ (j + 1) + 1) ≤ p := by
  have hb1 : 2 ^ (j + 1) = 2 * 2 ^ j := by rw [pow_succ]; ring
  have hb2 : 2 ^ (j + 2) = 4 * 2 ^ j := by rw [pow_succ, pow_succ]; ring
  rw [hb2] at hp
  rw [hb1, hb2]
  have hc : 0 < 2 ^ j := by positivity
  have h1 := Nat.div_add_mod p (2 * 2 ^ j)
  have h2 : p % (2 * 2 ^ j) < 2 * 2 ^ j := Nat.mod_lt _ (by omega)
  have h3 : 1 ≤ p / (2 * 2 ^ j) := by
    rw [Nat.le_div_iff_mul_le (by omega)]; omega
  generalize p / (2 * 2 ^ j) = a at *
  generalize p % (2 * 2 ^ j) = r at *
  generalize 2 ^ j = c at *
  constructor <;> nlinarith

/-- The thresholds are at least `1`. -/
theorem thr_pos (j p : ℕ) : 1 ≤ thr p j := Nat.le_add_left _ _

/-- The threshold is at most the modulus. -/
theorem thr_le (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) : thr p j ≤ p := by
  have h2 : 1 < 2 ^ (j + 1) := Nat.one_lt_two_pow (by omega)
  have h4 : 0 < 2 ^ (j + 2) := by positivity
  have : p / 2 ^ (j + 1) < p := Nat.div_lt_self (by omega) h2
  unfold thr; omega

/-- The probability lower bound for the thresholds. -/
theorem thr_hε (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) :
    (1 / 2 : ℝ) ^ (j + 2) * p ≤ (thr p j : ℝ) - 1 := by
  have h := (thr_arith j p hp).1
  unfold thr
  push_cast
  rw [add_sub_cancel_right, one_div_pow, one_div_mul_eq_div, div_le_iff₀ (by positivity),
    mul_comm]
  exact_mod_cast h

/-- The density upper bound for the thresholds. -/
theorem thr_hδ (j p : ℕ) (hp : 2 ^ (j + 2) ≤ p) :
    (thr p j : ℝ) ≤ (1 / 2 : ℝ) ^ j * p := by
  have h := (thr_arith j p hp).2
  unfold thr
  rw [one_div_pow, one_div_mul_eq_div, le_div_iff₀ (by positivity), mul_comm]
  exact_mod_cast h

/-- The gadgets of the constructed sequence. -/
noncomputable def mkGad (L : ℕ → ℕ) (j : ℕ) : Gadget where
  R := radR L j
  G := bufR L j (radR L j)
  p := primeSeq j
  f q := thr (primeSeq j q) j
  R_pos := lt_of_le_of_lt (Nat.zero_le _) (le_radR L j)
  G_pos := bufR_pos _ _ _
  p_pos q _ := (primeSeq_spec j q).1.pos
  p_coprime q _ q' _ hne :=
    (Nat.coprime_primes (primeSeq_spec j q).1 (primeSeq_spec j q').1).2
      fun h => hne (primeSeq_injective j h)
  f_pos _ _ := thr_pos _ _
  f_le q _ := thr_le _ _ (primeSeq_spec j q).2

/-- Gadget sequences exist with radices bounded below by any prescribed sequence. -/
theorem exists_gadgetSeq (L : ℕ → ℕ) : ∃ s : GadgetSeq, ∀ j, L j ≤ s.ρ j :=
  ⟨{ gad := mkGad L
     chain := fun _ => rfl
     hε := fun j q _ => thr_hε j _ (primeSeq_spec j q).2
     hδ := fun j q _ => thr_hδ j _ (primeSeq_spec j q).2
     hbuf := fun _ => le_max_left _ _ },
   fun j => (le_radR L j).le⟩

end GadgetSeq

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
