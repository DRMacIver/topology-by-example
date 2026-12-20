/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerShuffleGrid

/-!
# Boundary of the three shuffles

Two pairs of interior faces cancel directly. One pair cancels after
exchanging the two input triangles. Group the other faces by the edge
of an input triangle that they use. The discrepancy from the two
coboundaries is symmetric and cancels on summing over ordered pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower.Shuffle

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (μ : C(X × X, Y))
  (b : Co Y 3) (s t : Simplex X 2)

/-- The prism term using an edge of the first input. -/
def leftTerm (u : Simplex X 1) (t : Simplex X 2) : F :=
  atSimplex b (grid μ u t ![0, 1, 1, 1] ![0, 0, 1, 2])

/-- The two prism terms using an edge of the second input. -/
def rightTerm (s : Simplex X 2) (v : Simplex X 1) : F :=
  atSimplex b (xxy μ s v) + atSimplex b (xyx μ s v)

/-- The first diagonal cut together with the two terms at the last edge. -/
def correction : F :=
  atSimplex b (grid μ s t ![0, 1, 2, 2] ![0, 1, 1, 2]) +
    rightTerm μ b s (t.comp (stdFaceMap 0))

private def cut₁ : F := atSimplex b (grid μ s t ![0, 1, 2, 2] ![0, 0, 1, 2])

private def cut₂ : F := atSimplex b (grid μ s t ![0, 1, 1, 2] ![0, 0, 1, 2])

private theorem first_boundary :
    atSimplex (δ b) (xxyy μ s t) =
      leftTerm μ b (s.comp (stdFaceMap 0)) t +
      leftTerm μ b (s.comp (stdFaceMap 1)) t +
      cut₁ μ b s t +
      atSimplex b (xxy μ s (t.comp (stdFaceMap 1))) +
      atSimplex b (xxy μ s (t.comp (stdFaceMap 2))) := by
  rw [atSimplex_δ, Fin.sum_univ_five]
  simp only [xxyy, leftTerm, cut₁, xxy, grid_face, grid_left, grid_right]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex b) (congrArg₂ (grid μ s t) (by decide) (by decide))

private theorem second_boundary (hμ : ∀ x y, μ (x, y) = μ (y, x)) :
    atSimplex (δ b) (xyxy μ s t) =
      atSimplex b (xyx μ t (s.comp (stdFaceMap 0))) +
      atSimplex b (grid μ s t ![0, 1, 2, 2] ![0, 1, 1, 2]) +
      cut₁ μ b s t + cut₂ μ b s t +
      atSimplex b (xyx μ s (t.comp (stdFaceMap 2))) := by
  rw [atSimplex_δ, Fin.sum_univ_five]
  simp only [xyxy, cut₁, cut₂, xyx, grid_face, grid_right]
  repeat' apply congrArg₂ (· + ·)
  all_goals apply congrArg (atSimplex b)
  · rw [swap μ hμ s t]
    exact congrArg₂ (grid μ t s) (by decide) (by decide)
  all_goals exact congrArg₂ (grid μ s t) (by decide) (by decide)

private theorem third_boundary (hμ : ∀ x y, μ (x, y) = μ (y, x)) :
    atSimplex (δ b) (xyyx μ s t) =
      atSimplex b (xxy μ t (s.comp (stdFaceMap 0))) +
      atSimplex b (grid μ t s ![0, 1, 2, 2] ![0, 1, 1, 2]) +
      atSimplex b (xyx μ s (t.comp (stdFaceMap 1))) +
      cut₂ μ b s t + leftTerm μ b (s.comp (stdFaceMap 2)) t := by
  rw [atSimplex_δ, Fin.sum_univ_five]
  simp only [xyyx, cut₂, xxy, xyx, leftTerm, grid_face, grid_left, grid_right]
  repeat' apply congrArg₂ (· + ·)
  all_goals apply congrArg (atSimplex b)
  · rw [swap μ hμ s t]
    exact congrArg₂ (grid μ t s) (by decide) (by decide)
  · rw [swap μ hμ s t]
    exact congrArg₂ (grid μ t s) (by decide) (by decide)
  all_goals exact congrArg₂ (grid μ s t) (by decide) (by decide)

private theorem arrange (u₀ u₁ u₂ i j r r' v₀ v₁ v₂ w₀ w₁ w₂ v₀' w₀' : F) :
    u₀ + u₁ + i + v₁ + v₂ + (w₀' + r + i + j + w₂) + (v₀' + r' + w₁ + j + u₂) =
      u₀ + u₁ + u₂ + (v₀ + w₀ + (v₁ + w₁) + (v₂ + w₂)) +
        (r + (v₀ + w₀)) + (r' + (v₀' + w₀')) := by
  conv_lhs => rw [← add_zero (_ + _), ← twice (v₀ + w₀)]
  conv_rhs => rw [← add_zero (_ + _), ← twice i, ← add_zero (_ + _), ← twice j]
  ac_rfl

/-- The coboundary on the three shuffles is a sum of two coboundaries
on the input triangles and a pair of terms exchanged by transposition. -/
theorem total_delta (hμ : ∀ x y, μ (x, y) = μ (y, x)) :
    total μ (δ b) s t =
      atSimplex (δ (ofFn (fun u ↦ leftTerm μ b u t))) s +
      atSimplex (δ (ofFn (rightTerm μ b s))) t +
      correction μ b s t + correction μ b t s := by
  rw [total, first_boundary, second_boundary μ b s t hμ, third_boundary μ b s t hμ]
  rw [atSimplex_δ, atSimplex_δ, Fin.sum_univ_three, Fin.sum_univ_three]
  simp only [atSimplex_ofFn, correction, rightTerm]
  apply arrange

end TopologyByExample.CWPower.Shuffle
