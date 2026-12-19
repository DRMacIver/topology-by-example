/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerCupFaces

/-!
# Cup and cup-one on singular cochains modulo two

The subscripts give the degrees of the inputs. In the ordinary product the two
lists overlap at one vertex. For cup-one, the second list is a consecutive
interval, and the first uses both endpoints together with all the vertices
outside that interval. We sum over all positions of the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower.Cup

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- Add cochain values on a simplex. -/
theorem eval_add (a b : Co X n) (s : Simplex X n) :
    atSimplex (a + b) s = atSimplex a s + atSimplex b s := rfl

/-- The zero cochain vanishes on every simplex. -/
theorem eval_zero (s : Simplex X n) : atSimplex 0 s = 0 := rfl

/-- Ordinary cup product in bidegree (2,2). -/
def cup22 (a b : Co X 2) : Co X 4 :=
  ofFn fun s ↦ atSimplex a (sub s ![0, 1, 2]) * atSimplex b (sub s ![2, 3, 4])

/-- Ordinary cup product in bidegree (2,3). -/
def cup23 (a : Co X 2) (b : Co X 3) : Co X 5 :=
  ofFn fun s ↦ atSimplex a (sub s ![0, 1, 2]) * atSimplex b (sub s ![2, 3, 4, 5])

/-- Ordinary cup product in bidegree (3,2). -/
def cup32 (a : Co X 3) (b : Co X 2) : Co X 5 :=
  ofFn fun s ↦ atSimplex a (sub s ![0, 1, 2, 3]) * atSimplex b (sub s ![3, 4, 5])

/-- Ordinary cup product in bidegree (3,3). -/
def cup33 (a b : Co X 3) : Co X 6 :=
  ofFn fun s ↦ atSimplex a (sub s ![0, 1, 2, 3]) * atSimplex b (sub s ![3, 4, 5, 6])

/-- Cup-one in bidegree (2,2). -/
def one22 (a b : Co X 2) : Co X 3 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 2, 3]) * atSimplex b (sub s ![0, 1, 2]) +
    atSimplex a (sub s ![0, 1, 3]) * atSimplex b (sub s ![1, 2, 3])

/-- Cup-one in bidegree (2,3). -/
def one23 (a : Co X 2) (b : Co X 3) : Co X 4 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 3, 4]) * atSimplex b (sub s ![0, 1, 2, 3]) +
    atSimplex a (sub s ![0, 1, 4]) * atSimplex b (sub s ![1, 2, 3, 4])

/-- Cup-one in bidegree (3,2). -/
def one32 (a : Co X 3) (b : Co X 2) : Co X 4 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 2, 3, 4]) * atSimplex b (sub s ![0, 1, 2]) +
    atSimplex a (sub s ![0, 1, 3, 4]) * atSimplex b (sub s ![1, 2, 3]) +
    atSimplex a (sub s ![0, 1, 2, 4]) * atSimplex b (sub s ![2, 3, 4])

/-- Cup-one in bidegree (3,3). -/
def one33 (a b : Co X 3) : Co X 5 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 3, 4, 5]) * atSimplex b (sub s ![0, 1, 2, 3]) +
    atSimplex a (sub s ![0, 1, 4, 5]) * atSimplex b (sub s ![1, 2, 3, 4]) +
    atSimplex a (sub s ![0, 1, 2, 5]) * atSimplex b (sub s ![2, 3, 4, 5])

/-- Cup-one in bidegree (2,4). -/
def one24 (a : Co X 2) (b : Co X 4) : Co X 5 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 4, 5]) * atSimplex b (sub s ![0, 1, 2, 3, 4]) +
    atSimplex a (sub s ![0, 1, 5]) * atSimplex b (sub s ![1, 2, 3, 4, 5])

/-- Cup-one in bidegree (4,2). -/
def one42 (a : Co X 4) (b : Co X 2) : Co X 5 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 2, 3, 4, 5]) * atSimplex b (sub s ![0, 1, 2]) +
    atSimplex a (sub s ![0, 1, 3, 4, 5]) * atSimplex b (sub s ![1, 2, 3]) +
    atSimplex a (sub s ![0, 1, 2, 4, 5]) * atSimplex b (sub s ![2, 3, 4]) +
    atSimplex a (sub s ![0, 1, 2, 3, 5]) * atSimplex b (sub s ![3, 4, 5])

/-- Cup-one in bidegree (3,4). -/
def one34 (a : Co X 3) (b : Co X 4) : Co X 6 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 4, 5, 6]) * atSimplex b (sub s ![0, 1, 2, 3, 4]) +
    atSimplex a (sub s ![0, 1, 5, 6]) * atSimplex b (sub s ![1, 2, 3, 4, 5]) +
    atSimplex a (sub s ![0, 1, 2, 6]) * atSimplex b (sub s ![2, 3, 4, 5, 6])

/-- Cup-one in bidegree (4,3). -/
def one43 (a : Co X 4) (b : Co X 3) : Co X 6 :=
  ofFn fun s ↦
    atSimplex a (sub s ![0, 3, 4, 5, 6]) * atSimplex b (sub s ![0, 1, 2, 3]) +
    atSimplex a (sub s ![0, 1, 4, 5, 6]) * atSimplex b (sub s ![1, 2, 3, 4]) +
    atSimplex a (sub s ![0, 1, 2, 5, 6]) * atSimplex b (sub s ![2, 3, 4, 5]) +
    atSimplex a (sub s ![0, 1, 2, 3, 6]) * atSimplex b (sub s ![3, 4, 5, 6])

/-- The ordinary Leibniz rule in degree two. -/
theorem δ_cup22 (a b : Co X 2) :
    δ (cup22 a b) = cup32 (δ a) b + cup23 a (δ b) := by
  apply co_ext
  intro s
  simp only [cup22, cup32, cup23, eval_add, d4, d2, atSimplex_ofFn, sub3,
    Matrix.cons_val]
  grind only

/-- The two orders of the cup product differ by cup-one and its coboundary terms. -/
theorem δ_one22 (a b : Co X 2) :
    δ (one22 a b) = one32 (δ a) b + one23 a (δ b) + cup22 a b + cup22 b a := by
  apply co_ext
  intro s
  simp only [one22, one32, one23, cup22, eval_add, d3, d2, atSimplex_ofFn, sub3,
    Matrix.cons_val]
  grind only

/-- The cup-one coboundary formula in bidegree (2,3). -/
theorem δ_one23 (a : Co X 2) (b : Co X 3) :
    δ (one23 a b) = one33 (δ a) b + one24 a (δ b) + cup23 a b + cup32 b a := by
  apply co_ext
  intro s
  simp only [one23, one33, one24, cup23, cup32, eval_add, d4, d3, d2, atSimplex_ofFn,
    sub3, sub4, Matrix.cons_val]
  grind only

/-- The cup-one coboundary formula in bidegree (3,2). -/
theorem δ_one32 (a : Co X 3) (b : Co X 2) :
    δ (one32 a b) = one42 (δ a) b + one33 a (δ b) + cup32 a b + cup23 b a := by
  apply co_ext
  intro s
  simp only [one32, one42, one33, cup32, cup23, eval_add, d4, d3, d2, atSimplex_ofFn,
    sub3, sub4, Matrix.cons_val]
  grind only

/-- The cup-one coboundary formula in bidegree (3,3). -/
theorem δ_one33 (a b : Co X 3) :
    δ (one33 a b) = one43 (δ a) b + one34 a (δ b) + cup33 a b + cup33 b a := by
  apply co_ext
  intro s
  simp only [one33, one43, one34, cup33, eval_add, d5, d3, atSimplex_ofFn,
    sub4, Matrix.cons_val]
  grind only

end TopologyByExample.CWPower.Cup
