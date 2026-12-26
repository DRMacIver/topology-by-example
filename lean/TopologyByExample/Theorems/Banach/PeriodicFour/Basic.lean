/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Ring.Periodic
public import Mathlib.Analysis.Normed.Lp.PiLp

/-!
# Periodic real sequences

Use positive integer periods. Every finite family has a common period,
and averaging over any multiple gives the same value. This provides a
convenient concrete dense subspace for a fourth-power norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.Banach

/-- The submodule of sequences admitting a positive integer period. -/
def periodicSubmodule : Submodule ℝ (ℕ → ℝ) where
  carrier := {f | ∃ n : ℕ, 0 < n ∧ Periodic f n}
  zero_mem' := ⟨1, zero_lt_one, fun _ ↦ rfl⟩
  add_mem' := by
    rintro x y ⟨n, hn, hx⟩ ⟨m, hm, hy⟩
    exact ⟨m * n, Nat.mul_pos hm hn, (hx.nat_mul m).add
      (by rw [Nat.mul_comm]; exact hy.nat_mul n)⟩
  smul_mem' := by
    rintro c x ⟨n, hn, hx⟩
    exact ⟨n, hn, hx.smul c⟩

/-- A periodic sequence, to be equipped with the fourth-power mean norm. -/
def PeriodicFour := ↥periodicSubmodule

namespace PeriodicFour

instance : AddCommGroup PeriodicFour := inferInstanceAs (AddCommGroup periodicSubmodule)
instance : Module ℝ PeriodicFour := inferInstanceAs (Module ℝ periodicSubmodule)

instance : CoeFun PeriodicFour (fun _ ↦ ℕ → ℝ) where
  coe x := (x : ↥periodicSubmodule).val

/-- Bundle a sequence with a given positive period. -/
def mk (f : ℕ → ℝ) {n : ℕ} (hn : 0 < n) (h : Periodic f n) : PeriodicFour :=
  (⟨f, n, hn, h⟩ : ↥periodicSubmodule)

@[ext]
theorem ext {x y : PeriodicFour} (h : ∀ i, x i = y i) : x = y :=
  Subtype.ext (funext h)

@[simp] theorem zero_apply (i : ℕ) : (0 : PeriodicFour) i = 0 := rfl
@[simp] theorem add_apply (x y : PeriodicFour) (i : ℕ) : (x + y) i = x i + y i := rfl
@[simp] theorem sub_apply (x y : PeriodicFour) (i : ℕ) : (x - y) i = x i - y i := rfl
@[simp] theorem smul_apply (c : ℝ) (x : PeriodicFour) (i : ℕ) : (c • x) i = c * x i := rfl

/-- Every periodic sequence admits a positive period. -/
theorem exists_period (x : PeriodicFour) : ∃ n : ℕ, 0 < n ∧ Periodic x n :=
  (x : ↥periodicSubmodule).property

/-- A chosen positive period, not necessarily minimal. -/
def period (x : PeriodicFour) : ℕ := x.exists_period.choose

theorem period_pos (x : PeriodicFour) : 0 < x.period := x.exists_period.choose_spec.1

theorem periodic (x : PeriodicFour) : Periodic x x.period := x.exists_period.choose_spec.2

theorem periodic_of_dvd {x : PeriodicFour} {m n : ℕ} (hx : Periodic x m) (h : m ∣ n) :
    Periodic x n := by
  obtain ⟨k, rfl⟩ := h
  rw [Nat.mul_comm]
  exact hx.nat_mul k

theorem apply_mod {x : PeriodicFour} {n : ℕ} (hx : Periodic x n) (i : ℕ) :
    x (i % n) = x i := by
  have h := hx.nat_mul (i / n) (i % n)
  rw [Nat.cast_id, Nat.mul_comm, Nat.mod_add_div] at h
  exact h.symm

/-- Periodic sequences agree once a common block agrees. -/
theorem ext_period {x y : PeriodicFour} {n : ℕ} (hn : 0 < n) (hx : Periodic x n)
    (hy : Periodic y n) (h : ∀ i : Fin n, x i = y i) : x = y := by
  ext i
  rw [← apply_mod hx i, ← apply_mod hy i]
  exact h ⟨_, Nat.mod_lt i hn⟩

/-- Read a finite initial block. -/
def block (n : ℕ) : PeriodicFour →ₗ[ℝ] PiLp 4 (fun _ : Fin n ↦ ℝ) where
  toFun x := WithLp.toLp 4 fun i ↦ x i
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

@[simp] theorem block_apply (n : ℕ) (x : PeriodicFour) (i : Fin n) : block n x i = x i := rfl

/-- Repeat a nonempty block indefinitely. -/
def pattern {n : ℕ} (hn : 0 < n) (u : Fin n → ℝ) : PeriodicFour :=
  mk (fun k ↦ u ⟨k % n, Nat.mod_lt k hn⟩) hn (fun k ↦ by simp only [Nat.add_mod_right])

@[simp]
theorem pattern_apply {n : ℕ} (hn : 0 < n) (u : Fin n → ℝ) (i : Fin n) :
    pattern hn u i = u i := by
  change u ⟨i.val % n, _⟩ = u i
  exact congrArg u (Fin.ext (Nat.mod_eq_of_lt i.isLt))

theorem periodic_pattern {n : ℕ} (hn : 0 < n) (u : Fin n → ℝ) : Periodic (pattern hn u) n := by
  intro k
  change u ⟨(k + n) % n, _⟩ = u ⟨k % n, _⟩
  simp only [Nat.add_mod_right]

/-- The constant sequence with prescribed value. -/
def const (a : ℝ) : PeriodicFour := mk (fun _ ↦ a) zero_lt_one (fun _ ↦ rfl)

@[simp] theorem const_apply (a : ℝ) (i : ℕ) : const a i = a := rfl

theorem periodic_const (a : ℝ) (n : ℕ) : Periodic (const a) n := fun _ ↦ rfl

/-- Split a sum over a rectangle into consecutive blocks. -/
theorem sum_blocks (f : ℕ → ℝ) (m n : ℕ) :
    (∑ i ∈ range (m * n), f i) = ∑ j ∈ range m, ∑ i ∈ range n, f (j * n + i) := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.succ_mul, sum_range_add, ih, sum_range_succ]

/-- Summing any observable of a periodic sequence over several full
periods multiplies the result by the number of periods. -/
theorem sum_periodic {x : PeriodicFour} {n : ℕ} (hx : Periodic x n) (g : ℝ → ℝ) (m : ℕ) :
    (∑ i ∈ range (m * n), g (x i)) = m * ∑ i ∈ range n, g (x i) := by
  rw [sum_blocks (fun i ↦ g (x i))]
  have h (j i : ℕ) : x (j * n + i) = x i := by
    rw [Nat.add_comm]
    exact hx.nat_mul j i
  simp only [h, sum_const, card_range, nsmul_eq_mul]

end PeriodicFour

end TopologyByExample.Banach
