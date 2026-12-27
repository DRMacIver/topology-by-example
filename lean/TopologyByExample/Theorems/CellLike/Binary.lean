/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Diagonal
public import TopologyByExample.Theorems.CellLike.Leibniz

/-!
# Natural binary operations on cochains

Single out the case of two cochain inputs. Record how the primitive is
calculated in terms of the two simplex contractions, in preparation for
the degree argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped TensorProduct

/-- Test system for two ordinary cochains. -/
abbrev pair := Test.single.tensor Test.single

/-- A bilinear operation on cochains. -/
abbrev Binary := Op pair

variable {X Y : SSet.{0}} {p q n : ℕ}

/-- The ordinary cup product as a natural bilinear operation. -/
def aw : Binary :=
  Op.ofBin (A := Test.single) (B := Test.single) (fun {_} ↦ cup)
    (fun f a b ↦ cup_pull f a b)

namespace Op

variable (V : Binary)

/-- Evaluation on a pair of cochains. -/
def ev : Co X →ₗ[F] Co X →ₗ[F] Co X := V.bin

theorem ev_pull (a b : Co Y) (f : X ⟶ Y) :
    V.ev (pull f a) (pull f b) = pull f (V.ev a b) :=
  V.bin_res f a b

theorem ev_boundary (a b : Co X) :
    V.boundary.ev a b = d (V.ev a b) + (V.ev (d a) b + V.ev a (d b)) :=
  V.bin_boundary a b

theorem ev_symm (a b : Co X) :
    V.symm.ev a b = V.ev a b + V.ev b a := rfl

theorem ev_primitive (a b : Co X) (x : X.S) :
    V.primitive.ev a b x =
      let f := SSet.yonedaEquiv.symm x.simplex
      let a' := pull f a
      let b' := pull f b
      V.residual.ev (Simplex.hom a') b' (top x.dim) +
        V.residual.ev (Simplex.retract a') (Simplex.hom b') (top x.dim) := by
  change V.primitive.app (a ⊗ₜ[F] b) x = _
  rw [primitive_step, step_app, ← residual_app]
  let f := SSet.yonedaEquiv.symm x.simplex
  have e : pair.s (atCell x (a ⊗ₜ[F] b)) =
      Simplex.hom (pull f a) ⊗ₜ[F] pull f b +
        Simplex.retract (pull f a) ⊗ₜ[F] Simplex.hom (pull f b) := rfl
  rw [e, map_add]
  rfl

/-- The output degree is the sum of the input degrees less i. Negative
output degree is interpreted as the zero cochain. -/
def Degree (i : ℕ) : Prop :=
  ∀ ⦃X p q⦄ ⦃a b : Co X⦄, Pure p a → Pure q b →
    ∀ x : X.S, x.dim + i ≠ p + q → V.ev a b x = 0

theorem degree_symm (h : V.Degree n) : V.symm.Degree n := by
  intro X p q a b ha hb x hx
  rw [ev_symm, Pi.add_apply, h ha hb x hx, h hb ha x (by omega), add_zero]

end Op

theorem ev_aw (a b : Co X) : aw.ev a b = cup a b := rfl

theorem closed_aw : aw.Closed := by
  rw [Op.closed_iff]
  intro X a b
  change aw.boundary.ev a b = 0
  rw [Op.ev_boundary, ev_aw, ev_aw, ev_aw, d_cup, twice_zero]

theorem degree_aw : aw.Degree 0 := by
  intro X p q a b ha hb x hx
  exact ha.on_cup hb x hx

end TopologyByExample.CellLike
