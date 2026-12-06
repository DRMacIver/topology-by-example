/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.24: laws of cardinal arithmetic

Addition and multiplication of cardinal numbers are associative and commutative, multiplication distributes over
addition, and for all cardinals `κ`, `ν`, `μ` the three exponent laws `κ ^ (ν + μ) = κ ^ ν * κ ^ μ`,
`κ ^ (μ * ν) = (κ ^ ν) ^ μ` and `(κ * ν) ^ μ = κ ^ μ * ν ^ μ` hold. The statements are about cardinal numbers, so
they live on Mathlib's `Cardinal.{u}`, with Mathlib's cardinal addition, multiplication and exponentiation, which
are the book's operations (defined there by disjoint union, Cartesian product and set of functions). Each claim is
one theorem. Each claim is proved by the corresponding Mathlib result for the commutative semiring `Cardinal.{u}`
(`add_assoc`, `add_comm`, `mul_assoc`, `mul_comm`, `mul_add`, `power_add`, `power_mul` and `mul_power`), rather than by
building the book's bijections between function spaces by hand.

No item is omitted: the item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.24. Addition of cardinals is associative. -/
theorem cardinal_add_assoc (κ ν μ : Cardinal.{u}) : κ + ν + μ = κ + (ν + μ) := by
  exact add_assoc κ ν μ

/-- Halbeisen 3.24. Addition of cardinals is commutative. -/
theorem cardinal_add_comm (κ ν : Cardinal.{u}) : κ + ν = ν + κ := by
  exact add_comm κ ν

/-- Halbeisen 3.24. Multiplication of cardinals is associative. -/
theorem cardinal_mul_assoc (κ ν μ : Cardinal.{u}) : κ * ν * μ = κ * (ν * μ) := by
  exact mul_assoc κ ν μ

/-- Halbeisen 3.24. Multiplication of cardinals is commutative. -/
theorem cardinal_mul_comm (κ ν : Cardinal.{u}) : κ * ν = ν * κ := by
  exact mul_comm κ ν

/-- Halbeisen 3.24. Multiplication of cardinals distributes over addition: `κ · (ν + μ) = κ · ν + κ · μ`. -/
theorem cardinal_mul_add_distrib (κ ν μ : Cardinal.{u}) : κ * (ν + μ) = κ * ν + κ * μ := by
  exact mul_add κ ν μ

/-- Halbeisen 3.24. For cardinals `κ`, `ν`, `μ`, the power `κ ^ (ν + μ)` equals `κ ^ ν · κ ^ μ`. -/
theorem cardinal_power_add (κ ν μ : Cardinal.{u}) : κ ^ (ν + μ) = κ ^ ν * κ ^ μ := by
  exact Cardinal.power_add κ ν μ

/-- Halbeisen 3.24. For cardinals `κ`, `ν`, `μ`, the power `κ ^ (μ · ν)` equals `(κ ^ ν) ^ μ`. -/
theorem cardinal_power_mul (κ ν μ : Cardinal.{u}) : κ ^ (μ * ν) = (κ ^ ν) ^ μ := by
  rw [mul_comm μ ν, Cardinal.power_mul]

/-- Halbeisen 3.24. For cardinals `κ`, `ν`, `μ`, the power `(κ · ν) ^ μ` equals `κ ^ μ · ν ^ μ`. -/
theorem cardinal_mul_power (κ ν μ : Cardinal.{u}) : (κ * ν) ^ μ = κ ^ μ * ν ^ μ := by
  exact Cardinal.mul_power

end Halbeisen
