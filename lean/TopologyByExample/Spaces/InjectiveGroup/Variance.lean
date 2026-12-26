/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Vertical
import Mathlib.Tactic.Linarith

/-!
# Squared errors and consecutive projections

The decrease of the mean squared error is exactly the second moment of
the new increment. These elementary identities also apply to signed inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

variable {n m : ℕ} {h g : Stream → ℝ}

/-- Squared distance from the conditional mean on the first `n` coordinates. -/
def error (h : Stream → ℝ) (n : ℕ) : ℝ :=
  avg (fun v ↦ (h v - proj n h v) ^ 2)

/-- The change in the mean on passing from `n` to `n+1` coordinates. -/
def increment (h : Stream → ℝ) (n : ℕ) (v : Stream) : ℝ := proj (n + 1) h v - proj n h v

theorem increment_sub (h g : Stream → ℝ) (n : ℕ) (v : Stream) :
    increment (fun w ↦ h w - g w) n v = increment h n v - increment g n v := by
  unfold increment
  rw [proj_sub, proj_sub]
  ring

theorem square_diff (h g : Stream → ℝ)
    (hm : avg (fun v ↦ g v * h v) = avg (fun v ↦ g v ^ 2)) :
    avg (fun v ↦ (h v - g v) ^ 2) =
      avg (fun v ↦ h v ^ 2) - avg (fun v ↦ g v ^ 2) := by
  have e (v : Stream) :
      (h v - g v) ^ 2 = h v ^ 2 + g v ^ 2 - 2 * (g v * h v) := by ring
  simp only [e, avg.sub, avg.add, avg.scale, hm]
  ring

theorem avg_proj_mul_self (hp : Prefix m h) (n : ℕ) :
    avg (fun v ↦ proj n h v * h v) = avg (fun v ↦ proj n h v ^ 2) := by
  simpa only [sq] using (avg_mul_proj hp (proj_prefix n h)).symm

theorem error_eq (hp : Prefix m h) (n : ℕ) :
    error h n = avg (fun v ↦ h v ^ 2) - avg (fun v ↦ proj n h v ^ 2) :=
  square_diff _ _ (avg_proj_mul_self hp n)

theorem error_zero (hp : Prefix n h) : error h n = 0 := by
  simp only [error, proj_eval hp, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, avg.const]

theorem error_step (hp : Prefix m h) (n : ℕ) :
    error h n - error h (n + 1) = avg (fun v ↦ increment h n v ^ 2) := by
  have e := (avg_mul_proj hp ((proj_prefix n h).mono (Nat.le_succ n))).trans
    (avg_proj_mul_self hp n)
  unfold increment
  rw [square_diff _ _ e, error_eq hp, error_eq hp]
  ring

theorem sq_unit {x : ℝ} (hx : x ∈ Icc 0 1) : x ^ 2 ∈ Icc 0 1 :=
  ⟨sq_nonneg _, pow_le_one₀ hx.1 hx.2⟩

theorem sq_abs_le {x y : ℝ} (hx : x ∈ Icc 0 1) (hy : y ∈ Icc 0 1) :
    (x - y) ^ 2 ≤ |x - y| := by
  have h := abs_le_one hx hy
  rw [← sq_abs]
  nlinarith [abs_nonneg (x - y)]

theorem sq_diff_mem {x y : ℝ} (hx : x ∈ Icc 0 1) (hy : y ∈ Icc 0 1) :
    (x - y) ^ 2 ∈ Icc 0 1 :=
  ⟨sq_nonneg _, (sq_abs_le hx hy).trans (abs_le_one hx hy)⟩

theorem increment_bound (hh : ∀ v, h v ∈ Icc 0 1) (n : ℕ) (v : Stream) :
    increment h n v ^ 2 ∈ Icc 0 1 :=
  sq_diff_mem (proj_bounds hh _ _) (proj_bounds hh _ _)

theorem error_mem (hh : ∀ v, h v ∈ Icc 0 1) (n : ℕ) : error h n ∈ Icc 0 1 :=
  avg.bounds _ _ _ fun _ ↦ sq_diff_mem (hh _) (proj_bounds hh _ _)

theorem error_anti (hh : ∀ v, h v ∈ Icc 0 1) (hp : Prefix m h) :
    Antitone (error h) := by
  apply antitone_nat_of_succ_le
  intro i
  rw [← sub_nonneg, error_step hp]
  exact (avg.bounds _ 0 1 (increment_bound hh i)).1

end
end TopologyByExample.InjectiveGroup
