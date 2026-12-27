/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.Coordinate
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# A triangular homeomorphism of real sequences

Move each coordinate by an amount determined by the absolute values
of the preceding coordinates. The map sends the zero sequence to
the constant sequence with value one half. At every other input the
coordinate changes eventually become trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.Puncture

/-- Cumulative mass strictly before the current coordinate. -/
def mass (x : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => mass x n + |x n|

/-- The cumulative mass cannot decrease. -/
theorem monotone_mass (x : ℕ → ℝ) : Monotone (mass x) :=
  monotone_nat_of_le_succ fun n ↦ by rw [mass]; exact le_add_of_nonneg_right (abs_nonneg _)

/-- Nonnegative accumulated mass. -/
theorem mass_nonneg (x : ℕ → ℝ) (n : ℕ) : 0 ≤ mass x n :=
  (show mass x 0 = 0 from rfl) ▸ monotone_mass x (Nat.zero_le n)

/-- Threshold at which the change of the nth coordinate turns off. -/
def offset (n : ℕ) (d : ℝ) : ℝ := max (1 - n * d) 0 / 2

/-- The coordinate parameter always lies in the required interval. -/
theorem offset_mem (n : ℕ) {d : ℝ} (hd : 0 ≤ d) : offset n d ∈ Icc (0 : ℝ) (1 / 2) :=
  ⟨div_nonneg (le_max_right _ _) zero_le_two, div_le_div_of_nonneg_right
    (max_le (sub_le_self _ (by positivity)) zero_le_one) zero_le_two⟩

/-- The change at coordinate n depends only on the preceding inputs. -/
def forward (x : ℕ → ℝ) (n : ℕ) : ℝ := shift (offset n (mass x n)) (x n)

/-- Reconstruct cumulative mass from the output sequence. -/
def recoveredMass (y : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => recoveredMass y n + |unshift (offset n (recoveredMass y n)) (y n)|

/-- Recover each input from the corresponding output and the reconstructed mass. -/
def backward (y : ℕ → ℝ) (n : ℕ) : ℝ := unshift (offset n (recoveredMass y n)) (y n)

/-- Recovery is exact on the forward image. -/
theorem recoveredMass_forward (x : ℕ → ℝ) (n : ℕ) :
    recoveredMass (forward x) n = mass x n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [recoveredMass, ih, forward, unshift_shift (offset_mem _ (mass_nonneg x n)), mass]

/-- The recovered mass is precisely the mass of the reconstructed sequence. -/
theorem mass_backward (y : ℕ → ℝ) (n : ℕ) : mass (backward y) n = recoveredMass y n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [mass, ih, recoveredMass]; rfl

/-- The forward map has a left inverse on all real sequences. -/
@[simp] theorem backward_forward (x : ℕ → ℝ) : backward (forward x) = x := by
  funext n
  rw [backward, recoveredMass_forward, forward, unshift_shift (offset_mem _ (mass_nonneg x n))]

/-- The forward map has a right inverse on all real sequences. -/
@[simp] theorem forward_backward (y : ℕ → ℝ) : forward (backward y) = y := by
  funext n
  rw [forward, backward, ← mass_backward, shift_unshift (offset_mem _ (mass_nonneg _ _))]

/-- In computing the coordinates of the inverse, one can use the actual input mass. -/
theorem backward_apply (y : ℕ → ℝ) (n : ℕ) :
    backward y n = unshift (offset n (mass (backward y) n)) (y n) := by
  rw [mass_backward]; rfl

/-- The exceptional input is sent to a constant nonzero sequence. -/
@[simp] theorem forward_zero (n : ℕ) : forward 0 n = 1 / 2 := by
  have h : mass 0 n = 0 := by
    induction n with
    | zero => rfl
    | succ n ih => simp [mass, ih]
  simp [forward, h, offset, shift]

variable {X : Type*} [TopologicalSpace X] {f : X → ℕ → ℝ}

/-- Each cumulative mass is a continuous function of the coordinates. -/
theorem continuous_mass (hf : ∀ i, Continuous (fun x ↦ f x i)) (n : ℕ) :
    Continuous (fun x ↦ mass (f x) n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih => exact ih.add (hf n).abs

/-- Continuity of a coordinate parameter in the cumulative mass. -/
theorem continuous_offset {d : X → ℝ} (hd : Continuous d) (n : ℕ) :
    Continuous (fun x ↦ offset n (d x)) :=
  ((continuous_const.sub (continuous_const.mul hd)).max continuous_const).div_const _

/-- Coordinatewise continuity of the forward map. -/
theorem continuous_forward (hf : ∀ i, Continuous (fun x ↦ f x i)) (n : ℕ) :
    Continuous (fun x ↦ forward (f x) n) :=
  continuous_shift (continuous_offset (continuous_mass hf n) n) (hf n)

/-- The recovered cumulative masses are continuous functions of the coordinates. -/
theorem continuous_recoveredMass (hf : ∀ i, Continuous (fun x ↦ f x i)) (n : ℕ) :
    Continuous (fun x ↦ recoveredMass (f x) n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    exact ih.add (continuous_unshift (continuous_offset ih n) (hf n)
      (fun x ↦ offset_mem n (by rw [← mass_backward]; exact mass_nonneg _ _))).abs

/-- Coordinatewise continuity of the inverse map. -/
theorem continuous_backward (hf : ∀ i, Continuous (fun x ↦ f x i)) (n : ℕ) :
    Continuous (fun x ↦ backward (f x) n) :=
  continuous_unshift (continuous_offset (continuous_recoveredMass hf n) n) (hf n)
    (fun x ↦ offset_mem n (by rw [← mass_backward]; exact mass_nonneg _ _))

end TopologyByExample.Banach.Puncture
