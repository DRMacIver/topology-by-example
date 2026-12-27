/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.HalfInterval
import Mathlib.Tactic.Linarith

/-!
# Parametrizing the square between two boundary paths

Between the lower and upper broken paths, use straight-line
interpolation. The coordinate sum determines the parameter
on the two broken paths. Away from the common endpoints
the interpolation parameter is then unique.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open HalfInterval

namespace SquareBand

/-- Linear interpolation within the unit interval. -/
def mix (r a b : I) : I :=
  ⟨(1 - (r : ℝ)) * a + r * b,
    add_nonneg (mul_nonneg (sub_nonneg.mpr r.property.2) a.property.1)
      (mul_nonneg r.property.1 b.property.1),
    by nlinarith [mul_nonneg (sub_nonneg.mpr r.property.2) (sub_nonneg.mpr a.property.2),
      mul_nonneg r.property.1 (sub_nonneg.mpr b.property.2)]⟩

theorem mix_val (r a b : I) : (mix r a b : ℝ) = (1 - (r : ℝ)) * a + r * b := rfl

@[simp] theorem mix_zero (a b : I) : mix 0 a b = a := Subtype.ext (by simp [mix_val])

@[simp] theorem mix_one (a b : I) : mix 1 a b = b := Subtype.ext (by simp [mix_val])

@[simp] theorem mix_same (r a : I) : mix r a a = a := by
  apply Subtype.ext
  rw [mix_val]
  ring

@[fun_prop]
theorem continuous_mix {X : Type*} [TopologicalSpace X] {r a b : X → I} (hr : Continuous r)
    (ha : Continuous a) (hb : Continuous b) : Continuous (fun x ↦ mix (r x) (a x) (b x)) :=
  Continuous.subtype_mk (by fun_prop) _

theorem between {a b x : I} (ha : a ≤ x) (hb : x ≤ b) : ∃ r, mix r a b = x :=
  intermediate_value_Icc (show (0 : I) ≤ 1 by exact zero_le_one)
    (show Continuous (fun r ↦ mix r a b) by fun_prop).continuousOn
    (show x ∈ Set.Icc (mix 0 a b) (mix 1 a b) by simp [ha, hb]) |>.imp
      (fun _ h ↦ h.2)

/-- The two boundary paths bound a strip ending at opposite corners. -/
def band (r t : I) : I × I := (mix r (early t) (late t), mix r (late t) (early t))

@[fun_prop]
theorem continuous_band {X : Type*} [TopologicalSpace X] {r t : X → I} (hr : Continuous r)
    (ht : Continuous t) : Continuous (fun z ↦ band (r z) (t z)) := by
  unfold band
  fun_prop

theorem total (r t : I) : ((band r t).1 : ℝ) + (band r t).2 = 2 * t := by
  unfold band
  dsimp only
  rw [mix_val, mix_val]
  linarith [HalfInterval.total t]

theorem fibers {r s t u : I} (h : band r t = band s u) :
    t = u ∧ (r = s ∨ t = 0 ∨ t = 1) := by
  have ht : t = u := by
    have he := total r t
    rw [h, total] at he
    exact Subtype.ext (by linarith)
  subst u
  refine ⟨rfl, ?_⟩
  by_cases ha : t = 0 ∨ t = 1
  · exact Or.inr ha
  have hi := strict (not_or.mp ha).1 (not_or.mp ha).2
  have he := congrArg (fun z : I × I ↦ (z.2 : ℝ)) h
  change (mix r (late t) (early t) : ℝ) = (mix s (late t) (early t) : ℝ) at he
  rw [mix_val, mix_val] at he
  left
  apply Subtype.ext
  apply mul_right_cancel₀ (sub_pos.mpr hi).ne'
  linarith

end SquareBand

end TopologyByExample.CellLike
