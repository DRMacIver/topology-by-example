/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Square
public import Mathlib.LinearAlgebra.TensorProduct.Associator

/-!
# External products of natural cochain operations

Compare operations on two pairs of inputs. A product can be made before
applying the operation, or after interchanging the middle two inputs and
operating on each pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped TensorProduct

/-- Two pairs of cochain inputs. -/
abbrev quad := pair.tensor pair

variable {X : SSet.{0}}

namespace Op

/-- Evaluation on two pairs of separate cochains. -/
def four (T : Op quad) (a b c e : Co X) := T.bin (a ⊗ₜ[F] b) (c ⊗ₜ[F] e)

/-- Equality on simple tensors suffices. -/
theorem bin_eq_of_four (T U : Op quad)
    (h : ∀ a b c e : Co X, T.four a b c e = U.four a b c e) (u v : pair.V X) :
    T.bin u v = U.bin u v := by
  induction u using TensorProduct.inductionOn with
  | tmul a b =>
    induction v using TensorProduct.inductionOn with
    | tmul c e => exact h a b c e
    | add u v hu hv => rw [map_add, map_add, hu, hv]
  | add u v hu hv =>
    rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, hu, hv]

theorem four_boundary (T : Op quad) (a b c e : Co X) :
    T.boundary.four a b c e = d (T.four a b c e) +
      ((T.four (d a) b c e + T.four a (d b) c e) +
        (T.four a b (d c) e + T.four a b c (d e))) := by
  unfold four
  rw [bin_boundary]
  have he (x y : Co X) : pair.D (x ⊗ₜ[F] y) = d x ⊗ₜ[F] y + x ⊗ₜ[F] d y := rfl
  rw [he, he, map_add, LinearMap.add_apply, map_add]

theorem four_symm (T : Op quad) (a b c e : Co X) :
    T.symm.four a b c e = T.four a b c e + T.four c e a b := rfl

theorem four_add (T U : Op quad) (a b c e : Co X) :
    (T + U).four a b c e = T.four a b c e + U.four a b c e := rfl

theorem four_add_boundary (T U : Op quad) (a b c e : Co X) :
    (T + U).boundary.four a b c e = T.boundary.four a b c e + U.boundary.four a b c e :=
  T.bin_add_boundary U _ _

/-- Apply a binary operation to the products of the two pairs. -/
def before (P : Binary) : Op quad :=
  ofBin (A := pair) (B := pair) (fun {_} ↦ P.ev.compl₁₂ aw.app aw.app) (by
    intro X Y f a b
    rw [LinearMap.compl₁₂_apply, aw.natural, aw.natural, ev_pull, LinearMap.compl₁₂_apply])

theorem four_before (P : Binary) (a b c e : Co X) :
    P.before.four a b c e = P.ev (cup a b) (cup c e) := rfl

theorem four_before_boundary (P : Binary) (a b c e : Co X) :
    P.before.boundary.four a b c e = P.boundary.ev (cup a b) (cup c e) := by
  simp only [four_boundary, four_before, ev_boundary, d_cup, map_add, LinearMap.add_apply]

/-- Rearrange a pair of pairs. -/
def exchange : quad.V X ≃ₗ[F] quad.V X :=
  TensorProduct.tensorTensorTensorComm F (Co X) (Co X) (Co X) (Co X)

theorem exchange_res {Y : SSet.{0}} (f : X ⟶ Y) (t : quad.V Y) :
    exchange (quad.res f t) = quad.res f (exchange t) := by
  induction t using TensorProduct.inductionOn with
  | add u v hu hv => rw [map_add, map_add, hu, hv, map_add, map_add]
  | tmul u v =>
    induction u using TensorProduct.inductionOn with
    | add x y hx hy =>
      rw [TensorProduct.add_tmul, map_add, map_add, hx, hy, map_add, map_add]
    | tmul a b =>
      induction v using TensorProduct.inductionOn with
      | add x y hx hy =>
        rw [TensorProduct.tmul_add, map_add, map_add, hx, hy, map_add, map_add]
      | tmul c e => rfl

/-- Multiply the results of the operations on the two columns. -/
def after (P Q : Binary) : Op quad where
  app := (TensorProduct.lift (cup.compl₁₂ P.app Q.app)).comp exchange.toLinearMap
  natural f t := by
    simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, exchange_res]
    generalize exchange t = z
    induction z using TensorProduct.inductionOn with
    | add u v hu hv => rw [map_add, map_add, hu, hv, map_add, map_add]
    | tmul u v =>
      change cup (P.app (pair.res f u)) (Q.app (pair.res f v)) = pull f (cup (P.app u) (Q.app v))
      rw [P.natural, Q.natural, cup_pull]

theorem four_after (P Q : Binary) (a b c e : Co X) :
    (P.after Q).four a b c e = cup (P.ev a c) (Q.ev b e) := rfl

theorem four_after_boundary (P Q : Binary) (a b c e : Co X) :
    (P.after Q).boundary.four a b c e = cup (P.boundary.ev a c) (Q.ev b e) +
      cup (P.ev a c) (Q.boundary.ev b e) := by
  simp only [four_boundary, four_after, d_cup, ev_boundary, map_add, LinearMap.add_apply]
  ac_rfl

variable {ι : Type} [Fintype ι]

/-- Add a finite family of natural operations. -/
def sum {A : Test} (U : ι → Op A) : Op A where
  app := ∑ i, (U i).app
  natural f a := by
    simp only [LinearMap.sum_apply, Op.natural, map_sum]

theorem sum_four (U : ι → Op quad) (a b c e : Co X) :
    (sum U).four a b c e = ∑ i, (U i).four a b c e := by
  unfold four
  simp only [bin_apply, sum, LinearMap.sum_apply]

theorem sum_boundary_four (U : ι → Op quad) (a b c e : Co X) :
    (sum U).boundary.four a b c e = ∑ i, (U i).boundary.four a b c e := by
  simp only [four_boundary, sum_four, map_sum, Finset.sum_add_distrib]

theorem coherent_of_four (V : ℕ → Op quad)
    (h₀ : ∀ ⦃X⦄ (a b c e : Co X), (V 0).boundary.four a b c e = 0)
    (hs : ∀ i ⦃X⦄ (a b c e : Co X), (V (i + 1)).boundary.four a b c e =
      (V i).four a b c e + (V i).four c e a b) : Coherent V where
  start := (closed_iff _).mpr fun _ ↦ bin_eq_of_four _ 0 (fun a b c e ↦ h₀ a b c e)
  step i _ := bin_eq_of_four _ (V i).symm (fun a b c e ↦ hs i a b c e)

end Op

end TopologyByExample.CellLike
