/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AcyclicModels
public import Mathlib.AlgebraicTopology.SimplicialSet.Monoidal
import Mathlib.Algebra.BigOperators.Fin

/-!
# Acyclic models for simplicial prisms

The product of two simplices contracts by inserting the initial vertices
of the two factors at the same time. Use these models to treat cochains on
a simplex times a variable simplicial set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Prism

variable {m n p : ℕ}

/-- The product of two standard simplices. -/
abbrev Model (p m : ℕ) := Simplex p ⊗ Simplex m

/-- Simultaneously prepend the initial vertices of both factors. -/
def cone (x : Model p m _⦋n⦌) : Model p m _⦋n + 1⦌ :=
  (Simplex.cone x.1, Simplex.cone x.2)

theorem δ_cone_zero (x : Model p m _⦋n⦌) : (Model p m).δ 0 (cone x) = x :=
  Prod.ext (Simplex.face_cone x.1) (Simplex.face_cone x.2)

theorem δ_cone_succ (x : Model p m _⦋n + 1⦌) (i : Fin (n + 2)) :
    (Model p m).δ i.succ (cone x) = cone ((Model p m).δ i x) :=
  Prod.ext (Simplex.face_cone_succ x.1 i) (Simplex.face_cone_succ x.2 i)

/-- The pair of initial vertices. -/
def vertex (p m : ℕ) : Model p m _⦋0⦌ := (Simplex.origin p, Simplex.origin m)

theorem δ_cone_vertex (x : Model p m _⦋0⦌) :
    (Model p m).δ (1 : Fin 2) (cone x) = vertex p m :=
  Prod.ext (Simplex.cone_vertex x.1) (Simplex.cone_vertex x.2)

/-- The cochain homotopy to the initial vertices. -/
def hom : Co (Model p m) →ₗ[F] Co (Model p m) where
  toFun b x := b (.mk (cone x.simplex))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem hom_apply (b : Co (Model p m)) (x : Model p m _⦋n⦌) :
    hom b (.mk x) = b (.mk (cone x)) := rfl

/-- Evaluation at the initial vertex, followed by the unit. -/
def retract : Co (Model p m) →ₗ[F] Co (Model p m) where
  toFun b := b (.mk (vertex p m)) • unitCo _
  map_add' _ _ := by rw [Pi.add_apply, add_smul]
  map_smul' _ _ := by rw [Pi.smul_apply, smul_eq_mul, mul_smul]; rfl

theorem contraction (b : Co (Model p m)) :
    hom (d b) + d (hom b) = b + retract b := by
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  rw [Pi.add_apply, Pi.add_apply, hom_apply, d_mk, Fin.sum_univ_succ, δ_cone_zero]
  cases n with
  | zero =>
    rw [Fin.sum_univ_one]
    simp [retract, unitCo_mk, δ_cone_vertex x]
  | succ n =>
    rw [d_mk]
    have he : (∑ i : Fin (n + 2), b (.mk ((Model p m).δ i.succ (cone x)))) =
        ∑ i, hom b (.mk ((Model p m).δ i x)) := by
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [δ_cone_succ, hom_apply]
    rw [he, cancel_right]
    simp [retract, unitCo_mk]

/-- Cochains on the product with a fixed simplex as input system. -/
@[implicit_reducible] def test (p : ℕ) : Test where
  V X := Co (Simplex p ⊗ X)
  one _ := unitCo _
  D := d
  D_D := d_d
  D_one _ := d_unitCo _
  res f := pull (Simplex p ◁ f)
  res_one _ := pull_unitCo _
  res_comp _ _ _ := rfl
  res_id _ := rfl
  D_res _ _ := d_pull _ _
  s := hom
  e := retract
  s_one _ := by
    funext x
    exact (pure_part 0 (fun _ ↦ 1)) (.mk (cone x.simplex)) (Nat.succ_ne_zero _)
  e_scalar _ := ⟨_, rfl⟩
  contract := contraction

end Prism

end TopologyByExample.CellLike
