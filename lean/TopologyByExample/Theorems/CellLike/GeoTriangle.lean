/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoBlend
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# An edge and two parametrizations of a triangle

The first triangle parametrization collapses the left edge
of the square to the first vertex. The second collapses the
right edge to the last vertex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

/-- A single edge traversed in positive order. -/
def edge (t : I) : Geo 2 :=
  ofArray ![1 - (t : ℝ), (t : ℝ)] (by
    intro i
    fin_cases i
    · exact sub_nonneg.mpr t.property.2
    · exact t.property.1) (by simp [Fin.sum_univ_two])

theorem edge_weight (t : I) : (edge t).weight = ![1 - (t : ℝ), (t : ℝ)] := rfl

@[fun_prop]
theorem continuous_edge : Continuous edge := by
  apply Geo.continuous
  intro i
  simp only [edge_weight]
  fin_cases i
  · exact continuous_const.sub continuous_subtypeVal
  · exact continuous_subtypeVal

theorem edge_time (x : Geo 2) : edge (time x 1) = x := by
  have he := x.sum_weight
  rw [Fin.sum_univ_two] at he
  apply ext
  intro i
  fin_cases i
  · change 1 - x.weight 1 = x.weight 0
    linarith
  · rfl

/-- Cone the opposite edge to the first vertex. -/
def tri (s t : I) : Geo 3 :=
  ofArray ![1 - (s : ℝ), (s : ℝ) * (1 - t), (s : ℝ) * t] (by
    intro i
    fin_cases i
    · exact sub_nonneg.mpr s.property.2
    · exact mul_nonneg s.property.1 (sub_nonneg.mpr t.property.2)
    · exact mul_nonneg s.property.1 t.property.1) (by
      simp [Fin.sum_univ_three]
      ring)

/-- Cone the first edge to the last vertex. -/
def alt (s t : I) : Geo 3 :=
  ofArray ![(1 - (s : ℝ)) * (1 - t), (1 - (s : ℝ)) * t, (s : ℝ)] (by
    intro i
    fin_cases i
    · exact mul_nonneg (sub_nonneg.mpr s.property.2) (sub_nonneg.mpr t.property.2)
    · exact mul_nonneg (sub_nonneg.mpr s.property.2) t.property.1
    · exact s.property.1) (by
      simp [Fin.sum_univ_three]
      ring)

theorem tri_weight (s t : I) :
    (tri s t).weight = ![1 - (s : ℝ), (s : ℝ) * (1 - t), (s : ℝ) * t] := rfl

theorem alt_weight (s t : I) :
    (alt s t).weight = ![(1 - (s : ℝ)) * (1 - t), (1 - (s : ℝ)) * t, (s : ℝ)] := rfl

@[fun_prop]
theorem continuous_tri {X : Type*} [TopologicalSpace X] {s t : X → I}
    (hs : Continuous s) (ht : Continuous t) : Continuous (fun x ↦ tri (s x) (t x)) := by
  apply Geo.continuous
  intro i
  simp only [tri_weight]
  fin_cases i
  · exact continuous_const.sub hs.subtypeVal
  · exact hs.subtypeVal.mul (continuous_const.sub ht.subtypeVal)
  · exact hs.subtypeVal.mul ht.subtypeVal

@[fun_prop]
theorem continuous_alt {X : Type*} [TopologicalSpace X] {s t : X → I}
    (hs : Continuous s) (ht : Continuous t) : Continuous (fun x ↦ alt (s x) (t x)) := by
  apply Geo.continuous
  intro i
  simp only [alt_weight]
  fin_cases i
  · exact (continuous_const.sub hs.subtypeVal).mul (continuous_const.sub ht.subtypeVal)
  · exact (continuous_const.sub hs.subtypeVal).mul ht.subtypeVal
  · exact hs.subtypeVal

end Geo

end TopologyByExample.CellLike
