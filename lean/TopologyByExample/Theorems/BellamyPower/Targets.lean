/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Rat.Encodable
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Spiral coordinates and their targets

A new circle coordinate is free over one prescribed finite prefix. Elsewhere
it records the reciprocal of the squared distance to that prefix as an angle.
The targets are constructed with the coordinates, using a control sequence
to prescribe the free values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

/-- The ambient countable product of circles. -/
abbrev Stream := ℕ → Circle

/-- The complex values of a circle sequence. -/
def values (z : Stream) (i : ℕ) : ℂ := (z i).val

/-- Sum of squared distances to a given prefix, including coordinate `n`. -/
def energy (n : ℕ) (z : ℕ → ℂ) (t : Stream) : ℝ :=
  ∑ i ∈ Finset.range (n + 1), Complex.normSq (z i - (t i).val)

theorem energy_zero {n : ℕ} {z t : Stream} :
    energy n (values z) t = 0 ↔ ∀ i ≤ n, z i = t i := by
  unfold energy
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun _ _ ↦ Complex.normSq_nonneg _)]
  simp only [Finset.mem_range, Nat.lt_succ_iff, Complex.normSq_eq_zero, sub_eq_zero, values,
    Circle.coe_inj]

theorem energy_congr {n : ℕ} {z w : ℕ → ℂ} (h : ∀ i ≤ n, z i = w i) (t : Stream) :
    energy n z t = energy n w t := by
  unfold energy
  apply Finset.sum_congr rfl
  intro i hi
  rw [h i (Nat.le_of_lt_succ (Finset.mem_range.mp hi))]

/-- Enumerate a dense family of angles. -/
def angles : ℕ → ℚ := (exists_surjective_nat ℚ).choose

theorem angles_surjective : Surjective angles := (exists_surjective_nat ℚ).choose_spec

/-- The control at index `pair j k` copies control `j-1` before position `j`
and takes angle number `k` at position `j`. -/
def driver (n : ℕ) (i : ℕ) : Circle :=
  if _h : i < (Nat.unpair n).1 then driver ((Nat.unpair n).1 - 1) i
  else Circle.exp (angles (Nat.unpair n).2)
termination_by n
decreasing_by have := Nat.unpair_left_le n; omega

theorem driver_before {i j : ℕ} (h : i < j) (k : ℕ) :
    driver (Nat.pair j k) i = driver (j - 1) i := by
  rw [driver]
  simp [h]

theorem driver_at (j k : ℕ) : driver (Nat.pair j k) j = Circle.exp (angles k) := by
  rw [driver]
  simp

/-- Determine all threads through coordinate `n`. The prescribed prefix
at this stage is determined by the driver for this stage. -/
def state : ℕ → Stream → Stream
  | 0, c => c
  | n + 1, c =>
      let v := state n c
      let d := energy n (values v) (state n (driver n))
      update v (n + 1) (if d = 0 then c (n + 1) else Circle.exp d⁻¹)

/-- The target prefix at stage `n`. -/
def target (n : ℕ) := state n (driver n)

/-- The infinite sequence obtained from a control. -/
def fill (c : Stream) (n : ℕ) := state n c n

theorem state_eq (c : Stream) {n i : ℕ} (h : i ≤ n) : state n c i = fill c i := by
  induction n with
  | zero => obtain rfl := Nat.eq_zero_of_le_zero h; rfl
  | succ n ih =>
    rcases h.eq_or_lt with rfl | hi
    · rfl
    · rw [state]
      dsimp only
      rw [update_of_ne hi.ne, ih (Nat.le_of_lt_succ hi)]

theorem energy_state (c : Stream) (n : ℕ) :
    energy n (values (state n c)) (target n) = energy n (values (fill c)) (target n) :=
  energy_congr (fun _ h ↦ congrArg Subtype.val (state_eq c h)) _

/-- The denominator governing the next coordinate. -/
def gap (n : ℕ) (z : Stream) := energy n (values z) (target n)

theorem gap_zero {n : ℕ} {z : Stream} :
    gap n z = 0 ↔ ∀ i ≤ n, z i = target n i := energy_zero

theorem gap_congr {n : ℕ} {z w : Stream} (h : ∀ i ≤ n, z i = w i) : gap n z = gap n w :=
  energy_congr (fun i hi ↦ congrArg Subtype.val (h i hi)) _

@[simp] theorem fill_zero (c : Stream) : fill c 0 = c 0 := rfl

theorem fill_succ (c : Stream) (n : ℕ) : fill c (n + 1) =
    if gap n (fill c) = 0 then c (n + 1) else Circle.exp (gap n (fill c))⁻¹ := by
  rw [fill, state]
  dsimp only
  rw [update_self]
  unfold gap
  rw [← energy_state]
  rfl

end TopologyByExample.BellamyPower
