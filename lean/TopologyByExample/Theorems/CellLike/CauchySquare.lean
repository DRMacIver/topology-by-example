/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Conjugate

/-!
# Frobenius and conjugation on a degree-one class

Squaring a series in characteristic two retains only its
diagonal terms. Thus the inverse of total square on a class of
degree one is the series of its successive squares under Frobenius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Cauchy

variable {X : SSet.{0}}

theorem square_zero (u : ℕ → H X) (s : Finset (ℕ × ℕ))
    (hs : ∀ z ∈ s, z.swap ∈ s) (hne : ∀ z ∈ s, z.1 ≠ z.2) :
    ∑ z ∈ s, u z.1 * u z.2 = 0 := by
  refine sum_involution (fun z _ ↦ z.swap) ?_ ?_ hs (fun _ _ ↦ rfl)
  · intro z _
    change u z.1 * u z.2 + u z.2 * u z.1 = 0
    rw [mul_comm, twice_zero]
  · exact fun z hz _ e ↦ hne z hz (congrArg Prod.snd e)

theorem square_odd (u : ℕ → H X) {n : ℕ} (h : ¬∃ m, n = m + m) :
    prod u u n = 0 := by
  apply square_zero
  · intro z hz
    rw [mem_antidiagonal] at *
    exact (add_comm z.2 z.1).trans hz
  · intro z hz he
    exact h ⟨z.2, by rw [← mem_antidiagonal.mp hz, he]⟩

theorem square_even (u : ℕ → H X) (n : ℕ) :
    prod u u (n + n) = u n * u n := by
  have hm : (n, n) ∈ antidiagonal (n + n) := mem_antidiagonal.mpr rfl
  rw [prod, ← add_sum_erase _ _ hm, square_zero, add_zero]
  · rintro ⟨a, b⟩ hz
    simp only [mem_erase, mem_antidiagonal, Prod.swap_prod_mk, ne_eq, Prod.mk.injEq] at *
    exact ⟨by tauto, by omega⟩
  · rintro ⟨a, b⟩ hz
    simp only [mem_erase, mem_antidiagonal, ne_eq, Prod.mk.injEq] at *
    omega

theorem total_line {x : H X} (hx : Pure 1 x.val) :
    total (term 1 x) = term 1 x + term 2 (x * x) := by
  funext n
  cases n with
  | zero => rw [total_term_below _ (by decide)]; simp [term]
  | succ n =>
    rw [total_term _ (Nat.succ_pos _), Nat.succ_sub_succ_eq_sub, Nat.sub_zero]
    match n with
    | 0 => rw [Sq_zero hx]; simp [term]
    | 1 => rw [Sq_top]; simp [term]
    | n + 2 =>
      rw [Sq_unstable _ (by omega)]
      simp [term]

end Cauchy

namespace SqOp

open Cauchy

variable {X : SSet.{0}} {x : H X} {n : ℕ}

theorem inverse_line (hx : Pure 1 x.val) :
    inverse 1 x = term 1 x + prod (inverse 1 x) (inverse 1 x) := by
  rw [← inverse_mul hx hx]
  apply total_ext (graded_inverse _ _) ((graded_term hx).add (graded_inverse _ _))
  rw [total_add, total_line hx, inverse_total hx, inverse_total (H.pure_mul hx hx),
    add_assoc, twice_zero, add_zero]

theorem inverse_even (hx : Pure 1 x.val) (n : ℕ) :
    inverse 1 x (n + n) = inverse 1 x n * inverse 1 x n := by
  rw [congrFun (inverse_line hx) (n + n), Pi.add_apply, term,
    ite_eq_right (by omega), zero_add, square_even]

theorem inverse_dyadic (hx : Pure 1 x.val) (k : ℕ) :
    inverse 1 x (2 ^ k) = x ^ (2 ^ k) := by
  induction k with
  | zero => rw [pow_zero, pow_one, inverse_diagonal hx]
  | succ k ih =>
    rw [pow_succ', two_mul, inverse_even hx, ih, pow_add]

theorem inverse_support (hx : Pure 1 x.val) (h : inverse 1 x n ≠ 0) :
    ∃ k : ℕ, n = 2 ^ k := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases he : 1 = n
    · exact ⟨0, he.symm⟩
    have hn : 1 ≤ n := le_of_not_gt fun hn ↦ h (inverse_zero x hn)
    by_cases hm : ∃ m, n = m + m
    · obtain ⟨m, rfl⟩ := hm
      rw [inverse_even hx] at h
      obtain ⟨k, hk⟩ := ih m (by omega) (fun e ↦ h (by rw [e, zero_mul]))
      exact ⟨k + 1, by rw [pow_succ', two_mul, hk]⟩
    · rw [inverse_line hx, Pi.add_apply, term, ite_eq_right he, square_odd _ hm,
        zero_add] at h
      exact (h rfl).elim

end SqOp

end TopologyByExample.CellLike
