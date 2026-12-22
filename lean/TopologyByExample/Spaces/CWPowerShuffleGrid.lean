/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerShuffleBase
public import Mathlib.Data.Fin.VecNotation

/-!
# Simplices along paths in a product of two simplices

Two lists of vertex indices determine a simplex in a product. A letter
`x` advances in the first list and `y` in the second. After a symmetric
map on the product the coordinates can be exchanged freely.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWPower.Shuffle

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (μ : C(X × X, Y))
  {p q n : ℕ}

/-- The simplex in the target given by two lists of vertex indices. -/
def grid (s : Simplex X p) (t : Simplex X q)
    (u : Fin (n + 1) → Fin (p + 1)) (v : Fin (n + 1) → Fin (q + 1)) : Simplex Y n :=
  ⟨fun w ↦ μ (s (StdSimplex.map u w), t (StdSimplex.map v w)), by fun_prop⟩

/-- Faces delete the same position in both lists. -/
theorem grid_face (s : Simplex X p) (t : Simplex X q)
    (u : Fin (n + 2) → Fin (p + 1)) (v : Fin (n + 2) → Fin (q + 1)) (i : Fin (n + 2)) :
    (grid μ s t u v).comp (stdFaceMap i) = grid μ s t (u ∘ i.succAbove) (v ∘ i.succAbove) := by
  ext w
  simp only [grid, stdFaceMap, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_comp]

/-- Taking a face in the first input relabels the first list. -/
theorem grid_left (s : Simplex X (p + 1)) (t : Simplex X q) (i : Fin (p + 2))
    (u : Fin (n + 1) → Fin (p + 1)) (v : Fin (n + 1) → Fin (q + 1)) :
    grid μ (s.comp (stdFaceMap i)) t u v = grid μ s t (i.succAbove ∘ u) v := by
  ext w
  simp only [grid, stdFaceMap, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_comp]

/-- Taking a face in the second input relabels the second list. -/
theorem grid_right (s : Simplex X p) (t : Simplex X (q + 1)) (i : Fin (q + 2))
    (u : Fin (n + 1) → Fin (p + 1)) (v : Fin (n + 1) → Fin (q + 1)) :
    grid μ s (t.comp (stdFaceMap i)) u v = grid μ s t u (i.succAbove ∘ v) := by
  ext w
  simp only [grid, stdFaceMap, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_comp]

/-- Exchange the two coordinates after applying a symmetric map. -/
theorem swap (hμ : ∀ x y, μ (x, y) = μ (y, x)) (s : Simplex X p) (t : Simplex X q)
    (u : Fin (n + 1) → Fin (p + 1)) (v : Fin (n + 1) → Fin (q + 1)) :
    grid μ s t u v = grid μ t s v u :=
  ContinuousMap.ext fun _ ↦ hμ _ _

/-- Two steps in the first triangle followed by two in the second. -/
def xxyy (s t : Simplex X 2) : Simplex Y 4 :=
  grid μ s t ![0, 1, 2, 2, 2] ![0, 0, 0, 1, 2]

/-- Alternating steps starting in the first triangle. -/
def xyxy (s t : Simplex X 2) : Simplex Y 4 :=
  grid μ s t ![0, 1, 1, 2, 2] ![0, 0, 1, 1, 2]

/-- Both steps in the second triangle lie between those in the first. -/
def xyyx (s t : Simplex X 2) : Simplex Y 4 :=
  grid μ s t ![0, 1, 1, 1, 2] ![0, 0, 1, 2, 2]

/-- Add the three shuffles starting in the first triangle. -/
def total (a : Co Y 4) (s t : Simplex X 2) : F :=
  atSimplex a (xxyy μ s t) + atSimplex a (xyxy μ s t) + atSimplex a (xyyx μ s t)

/-- The first simplex of a triangular prism. -/
def xxy (s : Simplex X 2) (t : Simplex X 1) : Simplex Y 3 :=
  grid μ s t ![0, 1, 2, 2] ![0, 0, 0, 1]

/-- The middle simplex of a triangular prism. -/
def xyx (s : Simplex X 2) (t : Simplex X 1) : Simplex Y 3 :=
  grid μ s t ![0, 1, 1, 2] ![0, 0, 1, 1]

/-- The last simplex of a triangular prism. -/
def yxx (s : Simplex X 2) (t : Simplex X 1) : Simplex Y 3 :=
  grid μ s t ![0, 0, 1, 2] ![0, 1, 1, 1]

/-- Every coefficient cancels with a second copy. -/
theorem twice (x : F) : x + x = 0 := by
  rw [← two_mul, show (2 : F) = 0 by decide, zero_mul]

end TopologyByExample.CWPower.Shuffle
