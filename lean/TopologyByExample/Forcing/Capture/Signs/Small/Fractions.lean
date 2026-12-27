/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import TopologyByExample.Forcing.Capture.Signs.Small.Arithmetic
public import TopologyByExample.Forcing.Capture.Signs.Small.Expressions
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Rational comparisons on finite codes

Write each rational with numerator the difference of two natural numbers
and denominator the successor of a natural number. No reduction to lowest
terms is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

/-- Codes for rationals. -/
abbrev Fraction := ℕ × ℕ × ℕ

/-- Evaluation of a fraction. -/
def fraction (q : Fraction) : ℝ := ((q.1 : ℝ) - q.2.1) / (q.2.2 + 1)

/-- A code for the difference of two fractions. -/
def difference (p q : Fraction) : Fraction :=
  (p.1 * (q.2.2 + 1) + q.2.1 * (p.2.2 + 1),
    p.2.1 * (q.2.2 + 1) + q.1 * (p.2.2 + 1),
    (p.2.2 + 1) * (q.2.2 + 1) - 1)

theorem fraction_difference (p q : Fraction) :
    fraction (difference p q) = fraction p - fraction q := by
  have h : 1 ≤ (p.2.2 + 1) * (q.2.2 + 1) := Nat.mul_pos (by omega) (by omega)
  simp only [fraction, difference, Nat.cast_sub h, Nat.cast_one, Nat.cast_add,
    Nat.cast_mul, sub_add_cancel]
  field_simp
  ring

theorem rational (q : ℚ) : ∃ a, fraction a = q := by
  refine ⟨(q.num.toNat, (-q.num).toNat, q.den - 1), ?_⟩
  have h₁ : ((q.num.toNat : ℤ) - (-q.num).toNat) = q.num := by omega
  have h₂ : 1 ≤ q.den := q.den_pos
  rw [Rat.cast_def]
  simp only [fraction, Nat.cast_sub h₂, Nat.cast_one, sub_add_cancel]
  congr 1
  exact_mod_cast h₁

theorem between {x y : ℝ} : x < y ↔ ∃ q, x < fraction q ∧ fraction q < y := by
  constructor
  · intro h
    obtain ⟨q, hx, hy⟩ := exists_rat_btwn h
    obtain ⟨a, ha⟩ := rational q
    exact ⟨a, ha.symm ▸ hx, ha.symm ▸ hy⟩
  exact fun ⟨_, hx, hy⟩ ↦ hx.trans hy

@[simp] theorem fraction_nat (n : ℕ) : fraction (n, 0, 0) = n := by simp [fraction]

theorem fraction_cut (p q : Fraction) :
    fraction p < fraction q ↔
      p.1 * (q.2.2 + 1) + q.2.1 * (p.2.2 + 1) <
      q.1 * (p.2.2 + 1) + p.2.1 * (q.2.2 + 1) := by
  rw [fraction, fraction, div_lt_div_iff₀ (by positivity) (by positivity)]
  rw [← Nat.cast_lt (α := ℝ)]
  push_cast
  constructor <;> intro <;> linarith

variable [Numerical m] {p q : ZFSet.{u} → Oracle.{u} → α → Fraction}

theorem Fn.difference (hp : m.Fn p) (hq : m.Fn q) :
    m.Fn fun t f a ↦ Language.difference (p t f a) (q t f a) := by
  unfold Language.difference
  aform [hp, hq]

theorem Arith.fraction_lt (hp : m.Fn p) (hq : m.Fn q) :
    m.Arith fun t f a ↦ fraction (p t f a) < fraction (q t f a) := by
  simp_rw [fraction_cut]
  aform [hp, hq]

end Language

end TopologyByExample.Forcing.CaptureSmall
