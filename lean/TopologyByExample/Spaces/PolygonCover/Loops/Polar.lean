/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Angles

/-!
# Normalising a pair of real coordinates

Project a nonvanishing pair of functions to the unit circle. Signs on
the functions act by reflections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ComplexConjugate

namespace TopologyByExample.PolygonCover

/-- The complex number represented by two real coordinates. -/
def pair (x y : ℝ) : ℂ := x + y * Complex.I

theorem pair_ne_zero {x y : ℝ} (h : x ≠ 0 ∨ y ≠ 0) : pair x y ≠ 0 := by
  intro e
  have hx : x = 0 := by simpa [pair] using congrArg Complex.re e
  have hy : y = 0 := by simpa [pair] using congrArg Complex.im e
  exact h.elim (fun h ↦ h hx) fun h ↦ h hy

/-- Radial projection of a nonvanishing function. -/
def polar {X : Type*} [TopologicalSpace X] (f : C(X, ℂ)) (h : ∀ x, f x ≠ 0) :
    C(X, Circle) where
  toFun x := ⟨f x / (‖f x‖ : ℂ), by
    apply mem_sphere_zero_iff_norm.mpr
    simp [h x]⟩
  continuous_toFun := Continuous.subtype_mk
    (f.continuous.div (Complex.continuous_ofReal.comp f.continuous.norm)
      (fun x ↦ by simp [h x])) _

private theorem sign_pair (x y : ℝ) (u v : F) :
    pair (sign u * x) (sign v * y) =
      (if u + v = 0 then pair x y else conj (pair x y)) * (if u = 0 then 1 else -1) := by
  have h : ∀ u : F, u = 0 ∨ u = 1 := by decide
  rcases h u with rfl | rfl <;> rcases h v with rfl | rfl <;>
    simp [pair, sign_zero, sign_neg, show (1 : F) + 1 = 0 by decide] <;> ring

theorem reflect_pair {z : Circle} {x y : ℝ} (u v : F)
    (hz : (z : ℂ) = pair x y / (‖pair x y‖ : ℂ)) :
    let a := pair (sign u * x) (sign v * y)
    a / (‖a‖ : ℂ) = (reflect (u + v) u z : ℂ) := by
  dsimp only [reflect, ContinuousMap.coe_mk]
  rw [sign_pair]
  split_ifs <;> simp [-Circle.coe_inv, Circle.coe_inv_eq_conj, hz, neg_div]

end TopologyByExample.PolygonCover
