/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerBase
public import Mathlib.Data.Fin.VecNotation

/-!
# The cup square of a two-cochain

Use the first and last triangles of a singular four-simplex for the
Alexander–Whitney product over the field of two elements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWPower

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The affine triangle specified by three vertices of the four-simplex. -/
def faceMap4 (v : Fin 3 → Fin 5) : C(StdSimplex ℝ (Fin 3), StdSimplex ℝ (Fin 5)) :=
  ⟨StdSimplex.map v, StdSimplex.continuous_map ℝ v⟩

/-- The ordinary cup square in degree two. -/
def square (a : Co X 2) : Co X 4 :=
  ofFn fun s ↦ atSimplex a (s.comp (faceMap4 ![0, 1, 2])) *
    atSimplex a (s.comp (faceMap4 ![2, 3, 4]))

/-- Pullback commutes with the ordinary square. -/
@[simp] theorem pull_square (f : C(X, Y)) (a : Co Y 2) :
    pull f (square a) = square (pull f a) := by
  apply co_ext
  intro s
  simp only [square, atSimplex_pull, atSimplex_ofFn, ContinuousMap.comp_assoc]

end TopologyByExample.CWPower
