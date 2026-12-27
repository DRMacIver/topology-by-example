/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Data.Fintype.BigOperators

/-!
# Finite trigonometric sums on the integers

A sum remembers its finite list of points on the circle, allowing repeated
points. Its mass controls the modulus at every integer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section

/-- The character of the integers parametrized by a point of the circle. -/
def wave (x : Circle) (n : ℤ) : ℂ := (x ^ n : Circle)

@[simp]
theorem norm_wave (x : Circle) (n : ℤ) : ‖wave x n‖ = 1 := Circle.norm_coe _

@[simp]
theorem wave_one (n : ℤ) : wave 1 n = 1 := by simp [wave]

theorem wave_mul (x y : Circle) (n : ℤ) : wave (x * y) n = wave x n * wave y n := by
  rw [wave, mul_zpow, Circle.coe_mul]
  rfl

theorem wave_div (x y : Circle) (n : ℤ) : wave (x / y) n = wave x n / wave y n := by
  rw [wave, div_zpow, Circle.coe_div]
  rfl

theorem wave_ne_zero (x : Circle) (n : ℤ) : wave x n ≠ 0 := Circle.coe_ne_zero _

/-- A finite trigonometric sum. -/
structure Trig where
  /-- Index type. -/
  ι : Type
  /-- The family is finite. -/
  [finite : Fintype ι]
  /-- Coefficients of the atoms. -/
  c : ι → ℂ
  /-- Points of the circle. -/
  z : ι → Circle

attribute [instance] Trig.finite

namespace Trig

/-- Evaluation at an integer. -/
def eval (p : Trig) (n : ℤ) : ℂ := ∑ i, p.c i * wave (p.z i) n

/-- Sum of absolute values of the coefficients. -/
def mass (p : Trig) : ℝ := ∑ i, ‖p.c i‖

theorem mass_nonneg (p : Trig) : 0 ≤ p.mass :=
  Finset.sum_nonneg fun _ _ ↦ norm_nonneg _

theorem norm_eval_le (p : Trig) (n : ℤ) : ‖p.eval n‖ ≤ p.mass := by
  unfold eval mass
  exact (norm_sum_le _ _).trans_eq (Finset.sum_congr rfl fun i _ ↦ by
    rw [norm_mul, norm_wave, mul_one])

/-- All points, even those with zero coefficients, belong to the specified set. -/
def Inside (p : Trig) (V : Set Circle) : Prop := ∀ i, p.z i ∈ V

theorem Inside.mono {p : Trig} {V W : Set Circle} (h : p.Inside V) (hs : V ⊆ W) :
    p.Inside W := fun i ↦ hs (h i)

/-- A single atom of weight one. -/
def atom (z : Circle) : Trig where
  ι := Unit
  c _ := 1
  z _ := z

@[simp]
theorem eval_atom (x : Circle) (n : ℤ) : (atom x).eval n = wave x n := by
  change ∑ _i : Unit, (1 : ℂ) * wave x n = _
  simp

@[simp]
theorem mass_atom (x : Circle) : (atom x).mass = 1 := by
  change ∑ _i : Unit, ‖(1 : ℂ)‖ = _
  simp

theorem inside_atom {x : Circle} {V : Set Circle} (h : x ∈ V) :
    (atom x).Inside V := fun _ ↦ h

end Trig
end
end TopologyByExample.OpenI0
