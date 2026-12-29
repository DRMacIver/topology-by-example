/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Inactive
public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases

/-!
# Expanding the sum of the local weights

When the occurrence count of a direction is independent of the
specified signs, the local weights sum to the alternating count
of cells taken with positive signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

variable {p b c : Bits} {d e : Dir} {i j k : Axis} {t u : Bool}

/-- Every coordinate positive. -/
def plus : Bits := fun _ ↦ true

/-- A face in the positive directions. -/
def plane (i : Axis) : Dir := quad i plus

private def D (a b c : Option Bool) : Dir :=
  fun i ↦ if i = 0 then a else if i = 1 then b else c

private def triple : Dir ≃ Option Bool × Option Bool × Option Bool where
  toFun d := (d 0, d 1, d 2)
  invFun x := D x.1 x.2.1 x.2.2
  left_inv d := by funext i; fin_cases i <;> rfl
  right_inv _ := rfl

private theorem sum_dirs (f : Dir → ℤ) :
    (∑ d, f d) = ∑ a, ∑ b, ∑ c, f (D a b c) := by
  trans ∑ x, f (triple.symm x)
  · exact Fintype.sum_equiv triple _ _ fun d ↦ congrArg f (triple.left_inv d).symm
  simp only [Fintype.sum_prod_type]
  rfl

private theorem first (a b c : Option Bool) : update (D a b c) 0 (some false) =
    D (some false) b c := by funext i; fin_cases i <;> rfl

private theorem second (a b c : Option Bool) : update (D a b c) 1 (some false) =
    D a (some false) c := by funext i; fin_cases i <;> rfl

private theorem last (a b c : Option Bool) : update (D a b c) 2 (some false) =
    D a b (some false) := by funext i; fin_cases i <;> rfl

theorem expansion (n : Dir → ℤ)
    (h : ∀ d i, d i = some true → n (update d i (some false)) = n d)
    (ht : n (full plus) = 0) :
    (∑ d, n d * weight d) = 8 * (n center - (∑ i, n (ray i true)) + ∑ i, n (plane i)) := by
  have h₀ (b c) : n (D (some false) b c) = n (D (some true) b c) := by
    rw [← first (some true)]
    exact h _ 0 rfl
  have h₁ (a c) : n (D a (some false) c) = n (D a (some true) c) := by
    rw [← second a (some true)]
    exact h _ 1 rfl
  have h₂ (a b) : n (D a b (some false)) = n (D a b (some true)) := by
    rw [← last a b (some true)]
    exact h _ 2 rfl
  have hw (a b c) : weight (D a b c) = factor a * factor b * factor c := rfl
  have ht' : D (some true) (some true) (some true) = full plus := by
    funext i; fin_cases i <;> rfl
  have hc : D none none none = center := by funext i; fin_cases i <;> rfl
  have ha : D (some true) none none = ray 0 true := by funext i; fin_cases i <;> rfl
  have hb : D none (some true) none = ray 1 true := by funext i; fin_cases i <;> rfl
  have he : D none none (some true) = ray 2 true := by funext i; fin_cases i <;> rfl
  have hu : D none (some true) (some true) = plane 0 := by funext i; fin_cases i <;> rfl
  have hv : D (some true) none (some true) = plane 1 := by funext i; fin_cases i <;> rfl
  have hx : D (some true) (some true) none = plane 2 := by funext i; fin_cases i <;> rfl
  rw [sum_dirs]
  simp only [Fintype.sum_option, Fintype.sum_bool, hw, h₀, h₁, h₂, factor, Fin.sum_univ_three]
  rw [← ht'] at ht
  rw [← hc, ← ha, ← hb, ← he, ← hu, ← hv, ← hx]
  omega

end TopologyByExample.FixedPointIndex.Cubical
