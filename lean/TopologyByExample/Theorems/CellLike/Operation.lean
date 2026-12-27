/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Test

/-!
# Natural simplicial cochain operations

To find a primitive, first pull the input back to the model simplex and
contract there. Correct the resulting formula using the primitive already
defined on faces. After n+1 iterations it is stable through degree n.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

/-- Natural linear operation from a system of inputs to cochains. -/
structure Op (A : Test) where
  /-- The value of the operation. -/
  app : ∀ {X}, A.V X →ₗ[F] Co X
  natural : ∀ {X Y} (f : X ⟶ Y) (a : A.V Y), app (A.res f a) = pull f (app a)

namespace Op

variable {A : Test} {X Y : SSet.{0}} (T R : Op A) {m n : ℕ}

instance : Zero (Op A) where
  zero := ⟨fun {_} ↦ 0, by simp⟩

instance : Add (Op A) where
  add T R := ⟨fun {_} ↦ T.app + R.app, by simp [T.natural, R.natural]⟩

@[simp] theorem zero_app (a : A.V X) : (0 : Op A).app a = 0 := rfl

@[simp] theorem add_app (a : A.V X) : (T + R).app a = T.app a + R.app a := rfl

/-- The difference from a cochain map. -/
def boundary : Op A where
  app := d.comp T.app + T.app.comp A.D
  natural f a := by simp [T.natural]

theorem boundary_app (a : A.V X) : T.boundary.app a = d (T.app a) + T.app (A.D a) :=
  rfl

/-- The operation vanishes on the distinguished element. -/
def Reduced : Prop := ∀ X, T.app (A.one X) = 0

/-- The operation is a cochain map. -/
def Closed : Prop := ∀ ⦃X⦄ (a : A.V X), d (T.app a) = T.app (A.D a)

/-- The identity simplex of a representable. -/
def top (n : ℕ) : (Simplex n).S := .mk (SSet.yonedaEquiv (𝟙 (Simplex n)))

@[simp] theorem top_dim (n : ℕ) : (top n).dim = n := rfl

/-- The input viewed on the model at a given simplex. -/
def atCell (x : X.S) : A.V X →ₗ[F] A.V (Simplex x.dim) :=
  A.res (SSet.yonedaEquiv.symm x.simplex)

theorem atCell_res (f : X ⟶ Y) (x : X.S) (a : A.V Y) :
    atCell x (A.res f a) = atCell (x.map f) a := by
  unfold atCell
  rw [← A.res_comp, SSet.yonedaEquiv_symm_comp]
  rfl

theorem atCell_D (a : A.V X) (x : X.S) : atCell x (A.D a) = A.D (atCell x a) :=
  (A.D_res _ _).symm

theorem app_atCell (a : A.V X) (x : X.S) :
    T.app (atCell x a) (top x.dim) = T.app a x := by
  obtain ⟨n, x, rfl⟩ := x.mk_surjective
  simp only [atCell, T.natural, top, pull_mk, SSet.yonedaEquiv_symm_app_id]

/-- One step of the correction by the faces. -/
def step : Op A where
  app := {
    toFun := fun a x ↦
      let z := A.s (atCell x a)
      (T.app z + d (R.app z)) (top x.dim)
    map_add' := by
      intro a b
      funext x
      simp [add_add_add_comm]
    map_smul' := by
      intro r a
      funext x
      simp [mul_add] }
  natural := by
    intro X Y f a
    funext x
    simp only [LinearMap.coe_mk, AddHom.coe_mk, atCell_res]
    rfl

theorem step_app (a : A.V X) (x : X.S) :
    (T.step R).app a x = (T.app (A.s (atCell x a)) + d (R.app (A.s (atCell x a)))) (top x.dim) :=
  rfl

theorem reduced_step : (T.step R).Reduced := by
  intro X
  funext x
  simp [step_app, atCell]

/-- Successive approximations to the primitive of a closed reduced operation. -/
def approx : ℕ → Op A
  | 0 => 0
  | n + 1 => T.step (approx n)

theorem approx_eq (a : A.V X) (x : X.S) (hm : x.dim < m) (hn : x.dim < n) :
    (T.approx m).app a x = (T.approx n).app a x := by
  induction m generalizing X n with
  | zero => omega
  | succ m ih =>
    cases n with
    | zero => omega
    | succ n =>
      rw [approx, approx, step_app, step_app, Pi.add_apply, Pi.add_apply]
      apply congrArg (_ + ·)
      refine d_eq_on _ fun y hy ↦ ih _ _ ?_ ?_
      all_goals rw [top_dim] at hy; omega

/-- The stable operation. -/
def primitive : Op A where
  app := {
    toFun := fun a x ↦ (T.approx (x.dim + 1)).app a x
    map_add' := by intro a b; funext x; simp
    map_smul' := by intro r a; funext x; simp }
  natural := by
    intro X Y f a
    funext x
    simp only [LinearMap.coe_mk, AddHom.coe_mk, Op.natural]
    rfl

theorem primitive_app (a : A.V X) (x : X.S) :
    T.primitive.app a x = (T.approx (x.dim + 1)).app a x := rfl

theorem reduced_primitive : T.primitive.Reduced := by
  intro X
  funext x
  rw [primitive_app, approx, T.reduced_step _]

theorem primitive_step (a : A.V X) (x : X.S) :
    T.primitive.app a x = (T.step T.primitive).app a x := by
  rw [primitive_app, approx, step_app, step_app, Pi.add_apply, Pi.add_apply]
  apply congrArg (_ + ·)
  refine d_eq_on _ fun y hy ↦ T.approx_eq _ _ ?_ (Nat.lt_succ_self y.dim)
  rw [top_dim] at hy
  omega

end Op

end TopologyByExample.CellLike
