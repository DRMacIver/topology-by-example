/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoTriangle
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# Joining opposite edges of a tetrahedron

Use a cube with coordinates s,x,y. The parameter s measures
the mass on the last edge. The parameters x and y describe
the distribution within the two edges.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

/-- The join parametrization of a tetrahedron. -/
def tetra (s x y : I) : Geo 4 :=
  ofArray ![(1 - (s : ℝ)) * (1 - x), (1 - (s : ℝ)) * x, (s : ℝ) * (1 - y), (s : ℝ) * y] (by
    intro i
    fin_cases i
    · exact mul_nonneg (sub_nonneg.mpr s.property.2) (sub_nonneg.mpr x.property.2)
    · exact mul_nonneg (sub_nonneg.mpr s.property.2) x.property.1
    · exact mul_nonneg s.property.1 (sub_nonneg.mpr y.property.2)
    · exact mul_nonneg s.property.1 y.property.1) (by
      simp [Fin.sum_univ_four]
      ring)

theorem tetra_weight (s x y : I) :
    (tetra s x y).weight =
      ![(1 - (s : ℝ)) * (1 - x), (1 - (s : ℝ)) * x, (s : ℝ) * (1 - y), (s : ℝ) * y] := rfl

@[fun_prop]
theorem continuous_tetra {X : Type*} [TopologicalSpace X] {s x y : X → I}
    (hs : Continuous s) (hx : Continuous x) (hy : Continuous y) :
    Continuous (fun z ↦ tetra (s z) (x z) (y z)) := by
  apply Geo.continuous
  intro i
  fin_cases i
  · exact (continuous_const.sub hs.subtypeVal).mul (continuous_const.sub hx.subtypeVal)
  · exact (continuous_const.sub hs.subtypeVal).mul hx.subtypeVal
  · exact hs.subtypeVal.mul (continuous_const.sub hy.subtypeVal)
  · exact hs.subtypeVal.mul hy.subtypeVal

theorem tetra_right (s t : I) : tetra s 1 t = face 0 (tri s t) := by
  apply ext
  intro i
  rw [face_weight, tetra_weight, tri_weight]
  fin_cases i
  · change (1 - (s : ℝ)) * (1 - 1) = 0
    simp
  · exact mul_one (1 - (s : ℝ))
  · rfl
  · rfl

theorem tetra_left (s t : I) : tetra s 0 t = face 1 (tri s t) := by
  apply ext
  intro i
  rw [face_weight, tetra_weight, tri_weight]
  fin_cases i
  · change (1 - (s : ℝ)) * (1 - 0) = 1 - s
    simp
  · exact mul_zero (1 - (s : ℝ))
  · rfl
  · rfl

theorem tetra_top (s t : I) : tetra s t 1 = face 2 (alt s t) := by
  apply ext
  intro i
  rw [face_weight, tetra_weight, alt_weight]
  fin_cases i
  · rfl
  · rfl
  · change (s : ℝ) * (1 - 1) = 0
    simp
  · exact mul_one (s : ℝ)

theorem tetra_bottom (s t : I) : tetra s t 0 = face 3 (alt s t) := by
  apply ext
  intro i
  rw [face_weight, tetra_weight, alt_weight]
  fin_cases i
  · rfl
  · rfl
  · change (s : ℝ) * (1 - 0) = s
    simp
  · exact mul_zero (s : ℝ)

end Geo

end TopologyByExample.CellLike
