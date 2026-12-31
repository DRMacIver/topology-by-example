/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.GoodShift
public import TopologyByExample.Theorems.FixedPointCubical.BoxDetour
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Normalizing a sloping section

Use the transverse displacement and its quarter-turn as the transverse
basis, with a positive rescaling of the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

/-- Linear coordinate change from a unit interval and a transverse displacement. -/
def slantLinear (h : ℝ) (d : Shift) : Pt →ₗ[ℝ] Pt where
  toFun x := vec (x 0 * h) (x 1 * d.1 - x 2 * d.2) (x 1 * d.2 + x 2 * d.1)
  map_add' x y := by apply eq <;> simp <;> ring
  map_smul' s x := by apply eq <;> simp <;> ring

theorem slant_inj (hh : 0 < h) (hd : d ≠ 0) : Function.Injective (slantLinear h d) := by
  have h' : d.1 ^ 2 + d.2 ^ 2 ≠ 0 := by
    intro hw
    exact hd (Prod.ext (show d.1 = 0 by nlinarith [sq_nonneg d.2])
      (show d.2 = 0 by nlinarith [sq_nonneg d.1]))
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  have h₀ : x 0 * h = 0 := congrFun hx 0
  have h₁ : x 1 * d.1 - x 2 * d.2 = 0 := congrFun hx 1
  have h₂ : x 1 * d.2 + x 2 * d.1 = 0 := congrFun hx 2
  refine eq ((mul_eq_zero.mp h₀).resolve_right hh.ne') ?_ ?_
  · exact (mul_eq_zero.mp (show x 1 * (d.1 ^ 2 + d.2 ^ 2) = 0 by
      linear_combination d.1 * h₁ + d.2 * h₂)).resolve_right h'
  exact (mul_eq_zero.mp (show x 2 * (d.1 ^ 2 + d.2 ^ 2) = 0 by
    linear_combination -d.2 * h₁ + d.1 * h₂)).resolve_right h'

/-- Affine normalization of a sloping connection between two translated lines. -/
def slant (hl : l < r) (hn : p ≠ q) : Pt ≃ₜ Pt :=
  let A := LinearEquiv.ofInjectiveEndo (slantLinear (r - l) (q - p))
    (slant_inj (sub_pos.mpr hl) (sub_ne_zero.mpr hn.symm))
  A.toContinuousLinearEquiv.toHomeomorph.trans (Homeomorph.addLeft (atShift l p))

theorem slant_apply (hl : l < r) (hn : p ≠ q) (x) :
    slant hl hn x = atShift l p + slantLinear (r - l) (q - p) x := rfl

theorem slant_rules (hl : l < r) (hn : p ≠ q) : Rules univ (slant hl hn) :=
  (Rules.const _ (atShift l p)).plus (Rules.linear _ _)

theorem slant_plane (hl : l < r) (hn : p ≠ q) (t u) :
    slant hl hn (vec t u 0) = atShift (l + t * (r - l)) (p + u • (q - p)) := by
  apply eq <;> simp [slant_apply, atShift, slantLinear]

theorem slant_start (hl : l < r) (hn : p ≠ q) :
    slant hl hn start = atShift l p := by simp [start, slant_plane]

theorem slant_finish (hl : l < r) (hn : p ≠ q) :
    slant hl hn finish = atShift r q := by simp [finish, slant_plane]

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
