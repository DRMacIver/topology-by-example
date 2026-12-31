/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Action
public import Mathlib.GroupTheory.IsPerfect
import Mathlib.Tactic.Abel

/-!
# Potentials are invariant under a perfect group

Translating a primitive of an invariant weight changes it by a
constant, giving a homomorphism from the acting group to the
coefficient group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable {t u : Signature} {A : Type*} [AddCommGroup A]

omit [AddCommGroup A] in
private theorem constant (p : t.W → u.W → A)
    (left : ∀ x y i, p (x * t.s i) y = p x y)
    (right : ∀ x y j, p x (y * u.s j) = p x y)
    (x y) : p x y = p 1 1 := by
  have l : p x y = p 1 y := by
    induction x using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => rfl
    | mul_simple_right x i ih => exact (left x y i).trans ih
  refine l.trans ?_
  clear l
  induction y using u.matrix.toCoxeterSystem.simple_induction_right with
  | one => rfl
  | mul_simple_right y j ih => exact (right 1 y j).trans ih

namespace Diagram

variable {G : Type} [Group G] [Group.IsPerfect G] (R : Diagram t u G)

/-- A function whose two families of edge differences are invariant is
itself invariant under a perfect group. -/
theorem invariant (p : t.W → u.W → A)
    (h : ∀ g x y i, p ((R.a g).val * x) ((R.b g).val * y) -
      p ((R.a g).val * (x * t.s i)) ((R.b g).val * y) = p x y - p (x * t.s i) y)
    (k : ∀ g x y j, p ((R.a g).val * x) ((R.b g).val * y) -
      p ((R.a g).val * x) ((R.b g).val * (y * u.s j)) = p x y - p x (y * u.s j))
    (g : G) (x y) : p ((R.a g).val * x) ((R.b g).val * y) = p x y := by
  let c (g : G) := p (R.a g).val (R.b g).val - p 1 1
  have shift (g : G) (x y) :
      p ((R.a g).val * x) ((R.b g).val * y) - p x y = c g := by
    let d (x y) := p ((R.a g).val * x) ((R.b g).val * y) - p x y
    have l (x y i) : d (x * t.s i) y = d x y := by
      dsimp only [d]
      rw [sub_eq_iff_eq_add.mp (h g x y i)]
      abel
    have r (x y j) : d x (y * u.s j) = d x y := by
      dsimp only [d]
      rw [sub_eq_iff_eq_add.mp (k g x y j)]
      abel
    simpa only [c, d, mul_one] using constant d l r x y
  let f : G →* Multiplicative A := {
    toFun g := Multiplicative.ofAdd (c g)
    map_one' := by simp [c]
    map_mul' g g' := by
      apply Multiplicative.toAdd.injective
      change c (g * g') = c g + c g'
      rw [← shift g (R.a g').val (R.b g').val]
      simp only [c, map_mul, Subgroup.coe_mul, sub_add_sub_cancel] }
  have he : f g = 1 :=
    MonoidHom.mem_ker.mp (Group.Abelianization.commutator_le_ker f Group.IsPerfect.mem_commutator)
  exact sub_eq_zero.mp ((shift g x y).trans (congrArg Multiplicative.toAdd he))

end Diagram

end TopologyByExample.TriangleGroups.Dual
