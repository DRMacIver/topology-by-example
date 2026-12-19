/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerCupBase
import Mathlib.Tactic.FinCases

/-!
# Faces of singular simplices in low degrees

The coboundary of a cochain sums its values over all ways to omit one
vertex. We give the corresponding lists of indices up through dimension six.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWPower.Cup

variable {X : Type} [TopologicalSpace X] {m n k : ℕ}

/-- Restrict a singular simplex along a list of vertices. -/
def sub (s : Simplex X n) (v : Fin (m + 1) → Fin (n + 1)) : Simplex X m :=
  s.comp ⟨StdSimplex.map v, StdSimplex.continuous_map ℝ v⟩

/-- Iterated restrictions compose the two lists of indices. -/
theorem sub_sub (s : Simplex X n) (v : Fin (m + 1) → Fin (n + 1))
    (w : Fin (k + 1) → Fin (m + 1)) : sub (sub s v) w = sub s (v ∘ w) := by
  ext x
  simp only [sub, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_comp]

/-- Compose a list of three indices with a vertex map. -/
theorem sub3 (s : Simplex X n) (v : Fin (m + 1) → Fin (n + 1)) (w : Fin 3 → Fin (m + 1)) :
    sub (sub s v) w = sub s ![v (w 0), v (w 1), v (w 2)] := by
  rw [sub_sub]
  apply congrArg (sub s)
  funext i
  fin_cases i <;> rfl

/-- Compose a list of four indices with a vertex map. -/
theorem sub4 (s : Simplex X n) (v : Fin (m + 1) → Fin (n + 1)) (w : Fin 4 → Fin (m + 1)) :
    sub (sub s v) w = sub s ![v (w 0), v (w 1), v (w 2), v (w 3)] := by
  rw [sub_sub]
  apply congrArg (sub s)
  funext i
  fin_cases i <;> rfl

private theorem coboundary (a : Co X n) (s : Simplex X (n + 1)) :
    atSimplex (δ a) s = ∑ i : Fin (n + 2), atSimplex a (sub s i.succAbove) :=
  atSimplex_δ a s

/-- The four triangles in the boundary of a tetrahedron. -/
theorem d2 (a : Co X 2) (s : Simplex X 3) :
    atSimplex (δ a) s =
      atSimplex a (sub s ![1, 2, 3]) + atSimplex a (sub s ![0, 2, 3]) +
      atSimplex a (sub s ![0, 1, 3]) + atSimplex a (sub s ![0, 1, 2]) := by
  rw [coboundary, Fin.sum_univ_four]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex a) (congrArg (sub s) (by decide))

/-- The five facets of the four-simplex. -/
theorem d3 (a : Co X 3) (s : Simplex X 4) :
    atSimplex (δ a) s =
      atSimplex a (sub s ![1, 2, 3, 4]) + atSimplex a (sub s ![0, 2, 3, 4]) +
      atSimplex a (sub s ![0, 1, 3, 4]) + atSimplex a (sub s ![0, 1, 2, 4]) +
      atSimplex a (sub s ![0, 1, 2, 3]) := by
  rw [coboundary, Fin.sum_univ_five]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex a) (congrArg (sub s) (by decide))

/-- The six facets of the five-simplex. -/
theorem d4 (a : Co X 4) (s : Simplex X 5) :
    atSimplex (δ a) s =
      atSimplex a (sub s ![1, 2, 3, 4, 5]) + atSimplex a (sub s ![0, 2, 3, 4, 5]) +
      atSimplex a (sub s ![0, 1, 3, 4, 5]) + atSimplex a (sub s ![0, 1, 2, 4, 5]) +
      atSimplex a (sub s ![0, 1, 2, 3, 5]) + atSimplex a (sub s ![0, 1, 2, 3, 4]) := by
  rw [coboundary, Fin.sum_univ_six]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex a) (congrArg (sub s) (by decide))

/-- The seven facets of the six-simplex. -/
theorem d5 (a : Co X 5) (s : Simplex X 6) :
    atSimplex (δ a) s =
      atSimplex a (sub s ![1, 2, 3, 4, 5, 6]) + atSimplex a (sub s ![0, 2, 3, 4, 5, 6]) +
      atSimplex a (sub s ![0, 1, 3, 4, 5, 6]) + atSimplex a (sub s ![0, 1, 2, 4, 5, 6]) +
      atSimplex a (sub s ![0, 1, 2, 3, 5, 6]) + atSimplex a (sub s ![0, 1, 2, 3, 4, 6]) +
      atSimplex a (sub s ![0, 1, 2, 3, 4, 5]) := by
  rw [coboundary, Fin.sum_univ_seven]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex a) (congrArg (sub s) (by decide))

end TopologyByExample.CWPower.Cup
