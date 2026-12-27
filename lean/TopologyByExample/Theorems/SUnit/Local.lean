/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Interface

/-!
# Local heights for the two-term unit equation

At each place record the largest and smallest of the homogeneous
coordinates x, 1−x and 1. The tag records a choice of smallest coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Polynomial

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K]

/-- Local multiplicative height of the homogeneous triple. -/
def scale (v : AbsoluteValue K ℝ) (x : K) : ℝ := max 1 (max (v x) (v (1 - x)))

/-- Smallest of the three absolute values at this place. -/
def small (v : AbsoluteValue K ℝ) (x : K) : ℝ := min 1 (min (v x) (v (1 - x)))

/-- Logarithmic local proximity to the nearest of 0, 1 and ∞. -/
def weight (v : AbsoluteValue K ℝ) (x : K) : ℝ :=
  Real.log (scale v x) - Real.log (small v x)

/-- The index of a smallest coordinate, with ties resolved consistently. -/
def tag (v : AbsoluteValue K ℝ) (x : K) : Fin 3 :=
  if v x ≤ 1 ∧ v x ≤ v (1 - x) then 0
  else if v (1 - x) ≤ 1 then 1 else 2

/-- A nonzero auxiliary value with a saving at places of common proximity. -/
def Estimate (K : Type*) [Field K] : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ x y : K, x ≠ 0 → 1 - x ≠ 0 → y ≠ 0 → 1 - y ≠ 0 →
    ∃ P Q : ℤ[X], aeval x P + aeval x Q * y ≠ 0 ∧
      ∀ v : AbsoluteValue K ℝ, tag v x = tag v y →
        Real.log (v (aeval x P + aeval x Q * y)) ≤
          10 * (n : ℝ) + 3 * n * Real.log (scale v x) + Real.log (scale v y) -
            min (2 * n * weight v x) (weight v y)

end TopologyByExample.UnitEquation

end
