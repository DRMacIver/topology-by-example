/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Gradients
public import TopologyByExample.Theorems.TriangleGroups.Dual.Action

/-!
# Translation and uniqueness of potentials

The signed gradient is natural for linear changes of coefficients
and for translations. Its kernel consists precisely of constants.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Product

variable {t u : Signature} {A B : Type} [AddCommGroup A] [AddCommGroup B]

omit [AddCommGroup A] in
theorem chamber_constant (p : t.W × u.W → A)
    (h : ∀ x y i, p (x, y) = p (x * t.s i, y))
    (k : ∀ x y j, p (x, y) = p (x, y * u.s j))
    (w) : p w = p (1, 1) := by
  obtain ⟨x, y⟩ := w
  have hx : p (x, y) = p (1, y) := by
    induction x using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => rfl
    | mul_simple_right x i ih => exact (h x y i).symm.trans ih
  refine hx.trans ?_
  clear hx
  induction y using u.matrix.toCoxeterSystem.simple_induction_right with
  | one => rfl
  | mul_simple_right y j ih => exact (k 1 y j).symm.trans ih

theorem gradient_apply (p : t.W × u.W → A) (L : A →ₗ[ℤ] B) (s) :
    gradient (L ∘ p) s = L (gradient p s) := by
  rcases s with ⟨x, e⟩ | ⟨e, y⟩ <;> rw [gradient, gradient, map_smul, map_sub] <;> rfl

theorem gradient_shift (p : t.W × u.W → A) (c : A) (s) :
    gradient (fun w ↦ c + p w) s = gradient p s := by
  rcases s with ⟨x, e⟩ | ⟨e, y⟩ <;> rw [gradient, gradient, add_sub_add_left_eq_sub]

theorem gradient_translate (p : t.W × u.W → A) (d : t.D) (e : u.D) (s) :
    gradient (p ∘ move d e 4) s = gradient p (move d e 3 s) := by
  rcases s with ⟨x, f⟩ | ⟨f, y⟩ <;>
    simp only [gradient, move, Sum.map_inl, Sum.map_inr, Prod.map_apply, Function.comp_apply,
      tr₂, tr₁, Subgroup.coe_mul, phase, sign_translate, mul_assoc]

theorem gradient_unique {p q : t.W × u.W → A} (h : ∀ s, gradient p s = gradient q s)
    (w) : p w - q w = p (1, 1) - q (1, 1) := by
  apply chamber_constant (fun v ↦ p v - q v)
  · intro x y i
    have he := congrArg (phase x y • ·) (h (i12 (edge x i) y))
    rw [gradient_left, gradient_left, phase_cancel, phase_cancel] at he
    exact sub_eq_zero.mp (by rw [sub_sub_sub_comm, he, sub_self])
  intro x y j
  have he := congrArg (phase x y • ·) (h (i21 x (edge y j)))
  rw [gradient_right, gradient_right, phase_cancel, phase_cancel] at he
  exact sub_eq_zero.mp (by rw [sub_sub_sub_comm, he, sub_self])

end TopologyByExample.TriangleGroups.Dual.Twisted
