/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoSimplex

/-!
# Straight interpolation in a geometric simplex

Convex combinations of barycentric coordinates preserve
each common zero coordinate. This keeps a deformation on a
common face throughout the interpolation.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

variable {n : ℕ} {X : Type*} [TopologicalSpace X]

theorem hausdorff (n : ℕ) : T2Space (Geo n) :=
  inferInstanceAs (T2Space {w : Fin n → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
    ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a})

/-- The line segment between two points. -/
def blend (r : I) (a b : Geo n) : Geo n :=
  ofArray (fun i ↦ (1 - (r : ℝ)) * a.weight i + r * b.weight i)
    (fun i ↦ add_nonneg (mul_nonneg (sub_nonneg.mpr r.property.2) (a.weight_nonneg i))
      (mul_nonneg r.property.1 (b.weight_nonneg i))) (by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
        a.sum_weight, b.sum_weight, mul_one, mul_one, sub_add_cancel])

theorem blend_weight (r : I) (a b : Geo n) (i : Fin n) :
    (blend r a b).weight i = (1 - (r : ℝ)) * a.weight i + r * b.weight i := rfl

@[simp] theorem blend_zero (a b : Geo n) : blend 0 a b = a :=
  ext fun i ↦ by simp [blend_weight]

@[simp] theorem blend_one (a b : Geo n) : blend 1 a b = b :=
  ext fun i ↦ by simp [blend_weight]

theorem blend_boundary {a b : Geo n} {i : Fin n}
    (ha : a.weight i = 0) (hb : b.weight i = 0) (r : I) :
    Boundary (blend r a b) := ⟨i, by rw [blend_weight, ha, hb, mul_zero, mul_zero, add_zero]⟩

@[fun_prop]
theorem continuous_blend {r : X → I} {a b : X → Geo n}
    (hr : Continuous r) (ha : Continuous a) (hb : Continuous b) :
    Continuous (fun z ↦ blend (r z) (a z) (b z)) := by
  apply Geo.continuous
  intro i
  simp only [blend_weight]
  fun_prop

/-- A coordinate of a point of a simplex as a unit parameter. -/
def time (x : Geo n) (i : Fin n) : I := ⟨x.weight i, x.weight_nonneg i, le_one x i⟩

theorem time_val (x : Geo n) (i : Fin n) : (time x i : ℝ) = x.weight i := rfl

@[fun_prop]
theorem continuous_time (i : Fin n) : Continuous (fun x : Geo n ↦ time x i) :=
  Continuous.subtype_mk (continuous_weight _) _

end Geo

end TopologyByExample.CellLike
