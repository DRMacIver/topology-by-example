/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWSphereShuffle

/-!
# Cup squares of rational two-cocycles

The Alexander–Whitney formula defines the square. An explicit primitive
accounts for its change under a coboundary. On the product of two triangles
the formula has three terms, according to where each shuffle is at its midpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- Pull a cochain back along a continuous map. -/
def pull (f : C(X, Y)) (c : Co Y n) : Co X n := fun s ↦ c (f.comp s)

/-- Pullbacks commute with coboundaries. -/
lemma pull_δ (f : C(X, Y)) (c : Co Y n) : pull f (δ c) = δ (pull f c) := by
  funext s
  rw [δ_apply, pull, δ_apply]
  rfl

/-- The pullback of a cocycle is closed. -/
lemma pull_closed (f : C(X, Y)) {c : Co Y n} (hc : δ c = 0) : δ (pull f c) = 0 := by
  rw [← pull_δ, hc]
  rfl

/-- Change a cocycle by a coboundary. -/
def adjust (c : Co X 2) (l : Co X 1) : Co X 2 := c - δ l

/-- Adjustment preserves cocycles. -/
lemma adjust_closed {c : Co X 2} (hc : δ c = 0) (l : Co X 1) :
    δ (adjust c l) = 0 := by
  funext s
  have h : δ c s = 0 := congrFun hc s
  rw [delta2] at h
  simp only [adjust, delta2, Pi.sub_apply, delta1, subsub2, Matrix.cons_val, Pi.zero_apply]
  linarith

/-- The Alexander–Whitney cup square of a two-cochain. -/
def square (c : Co X 2) : Co X 4 :=
  fun s ↦ c (sub s ![0, 1, 2]) * c (sub s ![2, 3, 4])

/-- The cup square of a cocycle is closed. -/
lemma square_closed {c : Co X 2} (hc : δ c = 0) : δ (square c) = 0 := by
  funext s
  have h₁ : δ c (sub s ![0, 1, 2, 3]) = 0 := congrFun hc _
  have h₂ : δ c (sub s ![2, 3, 4, 5]) = 0 := congrFun hc _
  simp only [delta4, square, delta2, subsub3, Matrix.cons_val, Pi.zero_apply] at *
  linear_combination c (sub s ![3, 4, 5]) * h₁ + c (sub s ![0, 1, 2]) * h₂

/-- Pullback of a cup square. -/
lemma pull_square (f : C(X, Y)) (c : Co Y 2) : pull f (square c) = square (pull f c) := rfl

private def leftTerm (l : Co X 1) (c : Co X 2) : Co X 3 :=
  fun s ↦ l (sub s ![0, 1]) * c (sub s ![1, 2, 3])

private def rightTerm (c : Co X 2) (l : Co X 1) : Co X 3 :=
  fun s ↦ c (sub s ![0, 1, 2]) * l (sub s ![2, 3])

private lemma leftTerm_δ (l : Co X 1) {c : Co X 2} (hc : δ c = 0) (s : Simplex X 4) :
    δ (leftTerm l c) s = δ l (sub s ![0, 1, 2]) * c (sub s ![2, 3, 4]) := by
  have h : δ c (sub s ![1, 2, 3, 4]) = 0 := congrFun hc _
  simp only [leftTerm, delta3, delta2, delta1, subsub2, subsub3, Matrix.cons_val] at h ⊢
  linear_combination -l (sub s ![0, 1]) * h

private lemma rightTerm_δ (l : Co X 1) {c : Co X 2} (hc : δ c = 0) (s : Simplex X 4) :
    δ (rightTerm c l) s = c (sub s ![0, 1, 2]) * δ l (sub s ![2, 3, 4]) := by
  have h : δ c (sub s ![0, 1, 2, 3]) = 0 := congrFun hc _
  simp only [rightTerm, delta3, delta2, delta1, subsub2, subsub3, Matrix.cons_val] at h ⊢
  linear_combination l (sub s ![3, 4]) * h

private lemma delta3_sub (c b : Co X 3) (s : Simplex X 4) :
    δ (c - b) s = δ c s - δ b s := by
  simp only [delta3, Pi.sub_apply]
  ring

/-- If the square bounds, then so does the square after adjustment. -/
theorem adjust_square {c : Co X 2} (hc : δ c = 0) (l : Co X 1)
    (hb : ∃ a : Co X 3, δ a = square c) : ∃ a : Co X 3, δ a = square (adjust c l) := by
  obtain ⟨a, ha⟩ := hb
  refine ⟨a - leftTerm l c - rightTerm (adjust c l) l, funext fun s ↦ ?_⟩
  rw [delta3_sub, delta3_sub, ha, leftTerm_δ l hc, rightTerm_δ l (adjust_closed hc l)]
  simp only [adjust, square, Pi.sub_apply]
  ring

/-- Split the six shuffles according to the three possible midpoints. -/
theorem sh22_square (c : Co (X × Y) 2) (s : Simplex X 2) (t : Simplex Y 2) :
    sh22 (square c) s t =
      sh20 c s (sub t ![0]) * sh02 c (sub s ![2]) t +
      sh02 c (sub s ![0]) t * sh20 c s (sub t ![2]) -
      sh11 c (sub s ![0, 1]) (sub t ![0, 1]) * sh11 c (sub s ![1, 2]) (sub t ![1, 2]) := by
  simp only [sh22, square, sh11, sh20, sh02, sub_prod, subsub3, Matrix.cons_val, sub_id3]
  ring

end TopologyByExample.CWComplexes.Cochain
