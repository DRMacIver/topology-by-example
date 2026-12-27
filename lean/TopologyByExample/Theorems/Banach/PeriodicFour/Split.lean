/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.PeriodicFour.Norm

/-!
# Splitting into residue classes

A periodic sequence can be split into finitely many periodic sequences
and recovered by interleaving. The fourth power of the norm of the
original sequence is the average of those of its components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.Banach.PeriodicFour

variable {n : ℕ} (hn : 0 < n)

/-- A period of the input is a period of each row. -/
theorem row_periodic {x : PeriodicFour} {p : ℕ} (hx : Periodic x p) (i : Fin n) :
    Periodic (fun k ↦ x (k * n + i)) p := by
  intro k
  change x ((k + p) * n + i) = x (k * n + i)
  rw [Nat.add_mul, Nat.add_right_comm, Nat.mul_comm p n]
  exact hx.nat_mul n _

/-- Split a sequence into periodic sequences on residue classes. -/
def rows (n : ℕ) (x : PeriodicFour) (i : Fin n) : PeriodicFour :=
  mk (fun k ↦ x (k * n + i)) x.period_pos (row_periodic x.periodic i)

/-- Interleave a finite family of periodic sequences. -/
def interleave (x : Fin n → PeriodicFour) : PeriodicFour :=
  mk (fun k ↦ x ⟨k % n, Nat.mod_lt k hn⟩ (k / n))
    (Nat.mul_pos hn (show 0 < ∏ i, (x i).period from
      prod_pos fun i _ ↦ (x i).period_pos)) (by
      intro k
      simp only [Nat.add_mul_mod_self_left, Nat.add_mul_div_left _ _ hn]
      exact periodic_of_dvd (x _).periodic
        (dvd_prod_of_mem (fun i ↦ (x i).period) (mem_univ _)) _)

/-- The linear equivalence defined by splitting into residues. -/
def split : PeriodicFour ≃ₗ[ℝ] (Fin n → PeriodicFour) where
  toFun := rows n
  invFun := interleave hn
  left_inv x := ext fun k ↦ congrArg x (Nat.div_add_mod' k n)
  right_inv y := by
    funext i
    ext k
    have he : (⟨(k * n + i.val) % n, Nat.mod_lt _ hn⟩ : Fin n) = i :=
      Fin.ext (Nat.mul_add_mod_of_lt i.isLt)
    change y ⟨(k * n + i.val) % n, _⟩ ((k * n + i.val) / n) = y i k
    rw [he, Nat.add_comm, Nat.add_mul_div_right _ _ hn, Nat.div_eq_of_lt i.isLt, zero_add]
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp]
theorem split_apply (x : PeriodicFour) (i : Fin n) (k : ℕ) :
    split hn x i k = x (k * n + i) := rfl

/-- A sequence of period dividing the block size splits into constants. -/
theorem split_eq_const {x : PeriodicFour} (hx : Periodic x n) (i : Fin n) :
    split hn x i = const (x i) := by
  ext k
  rw [split_apply, const_apply, Nat.add_comm]
  exact hx.nat_mul _ _

@[simp]
theorem split_const (a : ℝ) (i : Fin n) : split hn (const a) i = const a := rfl

/-- The sum of the fourth powers of the norms of all rows. -/
theorem sum_norm_split (x : PeriodicFour) :
    ∑ i : Fin n, ‖split hn x i‖ ^ 4 = n * ‖x‖ ^ 4 := by
  have hrow (i : Fin n) : Periodic (split hn x i) x.period := row_periodic x.periodic i
  simp_rw [norm_pow x.period_pos (hrow _)]
  rw [← sum_div, sum_comm]
  have hsum (j : ℕ) : (∑ i : Fin n, x (j * n + i) ^ 4) =
      ∑ i ∈ range n, x (j * n + i) ^ 4 :=
    Fin.sum_univ_eq_sum_range (fun i ↦ x (j * n + i) ^ 4) n
  simp_rw [split_apply, hsum]
  rw [← sum_blocks (fun j ↦ x j ^ 4), Nat.mul_comm x.period n,
    sum_periodic x.periodic (fun t ↦ t ^ 4), mul_div_assoc, norm_pow x.period_pos x.periodic]

/-- Interleaving has the corresponding averaging formula. -/
theorem mul_norm_interleave (y : Fin n → PeriodicFour) :
    n * ‖(split hn).symm y‖ ^ 4 = ∑ i, ‖y i‖ ^ 4 := by
  rw [← sum_norm_split hn, LinearEquiv.apply_symm_apply]

/-- Joining constant sequences produces the specified periodic pattern. -/
theorem interleave_const (w : Fin n → ℝ) :
    (split hn).symm (fun i ↦ const (w i)) = pattern hn w := by
  apply (split hn).injective
  rw [LinearEquiv.apply_symm_apply]
  funext i
  rw [split_eq_const hn (periodic_pattern hn w), pattern_apply]

end TopologyByExample.Banach.PeriodicFour
