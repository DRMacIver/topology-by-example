/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoTriangleParam
public import TopologyByExample.Theorems.CellLike.BandQuotient
import Mathlib.Tactic.FinCases

/-!
# The boundary of the triangle parametrization

Each side of the parameter square either follows an edge
in increasing order or is stationary. A map constant along
the stationary side descends to the triangle.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

theorem tri_zero (t : I) : tri 0 t = face 2 (edge 0) := by
  apply ext
  intro i
  rw [face_weight, tri_weight, edge_weight]
  fin_cases i
  · rfl
  · exact zero_mul _
  · exact zero_mul _

theorem tri_one (t : I) : tri 1 t = face 0 (edge t) := by
  apply ext
  intro i
  rw [face_weight, tri_weight, edge_weight]
  fin_cases i
  · exact sub_self (1 : ℝ)
  · exact one_mul _
  · exact one_mul _

theorem tri_bottom (s : I) : tri s 0 = face 2 (edge s) := by
  apply ext
  intro i
  rw [face_weight, tri_weight, edge_weight]
  fin_cases i
  · rfl
  · change (s : ℝ) * (1 - 0) = s
    simp
  · exact mul_zero _

theorem tri_top (s : I) : tri s 1 = face 1 (edge s) := by
  apply ext
  intro i
  rw [face_weight, tri_weight, edge_weight]
  fin_cases i
  · rfl
  · change (s : ℝ) * (1 - 1) = 0
    simp
  · exact mul_one _

theorem tri_descend {X : Type*} [TopologicalSpace X] {f : I → I → X}
    (hf : Continuous (fun z : I × I ↦ f z.1 z.2)) (h : ∀ t t', f 0 t = f 0 t') :
    ∃ u : Geo 3 → X, Continuous u ∧ ∀ s t, u (tri s t) = f s t := by
  let := hausdorff 3
  have hs : Surjective (fun z : I × I ↦ tri z.1 z.2) := by
    intro x
    obtain ⟨s, t, he⟩ := tri_surj x
    exact ⟨(s, t), he⟩
  have he (x y : I × I) (e : tri x.1 x.2 = tri y.1 y.2) : f x.1 x.2 = f y.1 y.2 := by
    obtain ⟨hs, ht⟩ := tri_fiber e
    rcases ht with ht | ht
    · rw [← hs, ht, h x.2 y.2]
    · rw [hs, ht]
  obtain ⟨u, hu, hu'⟩ := descend_compact (by fun_prop) hs hf he
  exact ⟨u, hu, fun s t ↦ hu' (s, t)⟩

theorem blend_tri_alt (r s t : I) (he : s = 0 ∨ s = 1 ∨ t = 0 ∨ t = 1) :
    Boundary (blend r (alt s t) (tri t s)) := by
  rcases he with rfl | rfl | rfl | rfl
  · apply blend_boundary (i := 2) <;> simp [alt_weight, tri_weight]
  · apply blend_boundary (i := 1) <;> simp [alt_weight, tri_weight]
  · apply blend_boundary (i := 1) <;> simp [alt_weight, tri_weight]
  · apply blend_boundary (i := 0) <;> simp [alt_weight, tri_weight]

end Geo

end TopologyByExample.CellLike
