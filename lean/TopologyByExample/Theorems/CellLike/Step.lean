/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LoopComposition

/-!
# Elementary operations with fixed output

Index elementary squares by both their degrees. This is convenient
for triangular inversion and the generation of all operations by
sums and composition of elementary squares.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

variable {p q i : ℕ} {X : SSet.{0}} {x : H X}

/-- The square taking degree p into degree q, with zero outside the range
`p ≤ q ≤ 2p`. -/
def step (p q : ℕ) : SqOp p q :=
  if h : p ≤ q ∧ q ≤ p + p then
    ofWord ⟨[p + p - q], ⟨trivial, by change p + p - q ≤ p; omega⟩,
      by simp only [Iterated.degree]; omega⟩
  else 0

theorem run_step (h : p ≤ q) (hx : Pure p x.val) :
    (step p q).run x = Sq p (q - p) x := by
  unfold step
  split
  · next he =>
    rw [run_word, hx.grade_eq, ← sq_sub _ (show q - p ≤ p by omega)]
    change sq (p + p - q) x = _
    rw [show p + p - q = p - (q - p) by omega]
  · next he => rw [run_zero, Sq_unstable _ (by omega)]

theorem step_square (p i : ℕ) : step p (p + i) = square p i := by
  apply ext
  rw [run_step (Nat.le_add_right _ _) (Space.pure_fundamental _),
    apply_square _ (Space.pure_fundamental _), Nat.add_sub_cancel_left]

theorem step_id (p : ℕ) : step p p = id p := (step_square p 0).trans (square_zero _)

theorem step_top (p : ℕ) : step p (p + p) = top p := step_square p p

theorem step_lower (h : i ≤ p) :
    step p (p + p - i) =
      ofWord ⟨[i], ⟨trivial, h⟩, rfl⟩ := by
  apply Subtype.ext
  rw [← run_fundamental (step p _), run_step (by omega) (Space.pure_fundamental _),
    show p + p - i - p = p - i by omega, Sq_sub _ h]
  rfl

theorem step_zero (h : p + p < q) : step p q = 0 := by
  rw [step, dite_eq_right (by omega)]

theorem loop_step (p q : ℕ) : loop (step (p + 1) (q + 1)) = step p q := by
  by_cases h : p ≤ q
  · by_cases e : q ≤ p + p
    · let w : SqWord p q := ⟨[p + p - q], ⟨trivial, by change p + p - q ≤ p; omega⟩,
        by simp only [Iterated.degree]; omega⟩
      have h' : step (p + 1) (q + 1) = ofWord w.shift := by
        apply ext
        rw [run_step (by omega) (Space.pure_fundamental _),
          ← sq_sub _ (by omega), run_word, (Space.pure_fundamental _).grade_eq]
        change sq _ _ = sq (p + p - q + 1) _
        rw [show p + 1 - (q + 1 - (p + 1)) = p + p - q + 1 by omega]
      rw [h', loop_shift, step, dite_eq_left ⟨h, e⟩]
    · rw [step_zero (by omega : p + p < q)]
      by_cases hq : q = p + 1 + p
      · subst q
        exact (congrArg (@loop p (p + 1 + p)) (step_top (p + 1))).trans (loop_top p)
      · rw [step_zero (by omega), map_zero]
  · rw [zero_of_lt (step p q) (by omega),
      zero_of_lt (step (p + 1) (q + 1)) (by omega), map_zero]

end SqOp

end TopologyByExample.CellLike
