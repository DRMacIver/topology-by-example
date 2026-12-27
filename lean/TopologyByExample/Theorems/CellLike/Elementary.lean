/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Composition
public import TopologyByExample.Theorems.CellLike.UpperCartan

/-!
# Elementary squares as operations

Degree-preserving words give only the identity. The positive-degree
operations vanish on degree zero. The elementary squares are defined
even in their unstable range by extending by zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {p q i : ℕ} {X : SSet.{0}}

theorem Iterated.Valid.zero {w : List ℕ} (h : Valid 0 w) : degree 0 w = 0 := by
  induction w with
  | nil => rfl
  | cons i w ih => rw [degree, ih h.1]; omega

theorem Iterated.Valid.same {w : List ℕ} (h : Valid p w) (e : degree p w = p)
    {x : H X} (hx : Pure p x.val) : eval w x = x := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [degree] at e
    rw [Valid] at h
    have := h.1.lower
    have hi : i = p := by omega
    rw [eval_cons, hi, ih h.1 (by omega), sq_bottom hx]

namespace SqOp

theorem id_ne_zero (p : ℕ) : id p ≠ 0 := fun e ↦ Space.fundamental_ne_zero p
  ((id_val p).symm.trans (congrArg Subtype.val e))

theorem zero_left (a : SqOp 0 q) (h : 0 < q) : a = 0 := by
  obtain ⟨s, rfl⟩ := word_sum a
  exact Finset.sum_eq_zero fun w _ ↦ (h.ne (w.valid.zero.symm.trans w.degree)).elim

theorem diagonal (a : SqOp p p) : a = 0 ∨ a = id p := by
  induction a using induction_on with
  | zero => exact Or.inl rfl
  | word w =>
    right
    apply Subtype.ext
    rw [id_val]
    exact w.valid.same w.degree (Space.pure_fundamental _)
  | add a b ha hb =>
    rcases ha with rfl | rfl
    · rwa [zero_add]
    · rcases hb with rfl | rfl
      · exact Or.inr (add_zero _)
      · exact Or.inl (twice_zero _)

/-- Elementary upper square. -/
def square (p j : ℕ) : SqOp p (p + j) :=
  if h : j ≤ p then
    ofWord ⟨[p - j], ⟨trivial, Nat.sub_le _ _⟩, by simp only [Iterated.degree]; omega⟩
  else 0

theorem run_square (p j : ℕ) (x : H X) :
    (square p j).run x = Sq p j (grade p x) := by
  unfold square
  split
  · next h => rw [run_word, ← sq_sub _ h]; rfl
  · next h => rw [run_zero, Sq_unstable _ (lt_of_not_ge h)]

theorem apply_square (j : ℕ) {x : H X} (hx : Pure p x.val) :
    (square p j).run x = Sq p j x := by rw [run_square, hx.grade_eq]

theorem square_zero (p : ℕ) : square p 0 = id p := by
  apply ext
  rw [apply_square _ (Space.pure_fundamental _), Sq_zero (Space.pure_fundamental _),
    run_id, (Space.pure_fundamental _).grade_eq]

theorem square_unstable (h : p < i) : square p i = 0 := by
  rw [square, dite_eq_right h.not_ge]

/-- The Frobenius operation. -/
def top (p : ℕ) : SqOp p (p + p) := square p p

theorem top_word (p : ℕ) : top p = ofWord ⟨[0], ⟨trivial, Nat.zero_le _⟩, rfl⟩ := by
  unfold top square
  rw [dite_eq_left le_rfl]
  simp only [Nat.sub_self]
  rfl

theorem run_top {x : H X} (hx : Pure p x.val) :
    (top p).run x = x * x := by rw [top, apply_square _ hx, Sq_top]

theorem top_val (a : SqOp p q) : ((top q).comp a).val = a.val * a.val := by
  rw [comp_val, run_top a.pure]

end SqOp

end TopologyByExample.CellLike
