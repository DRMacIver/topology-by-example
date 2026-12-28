/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Test
public import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# Tensor products of cochain inputs

The two-term contraction uses the retraction in the first factor.  It needs
no exchange of the factors and no Künneth theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped TensorProduct

namespace Test

variable (A B : Test)

/-- The tensor product of two systems of cochain inputs. -/
@[implicit_reducible] def tensor : Test where
  V X := A.V X ⊗[F] B.V X
  one X := A.one X ⊗ₜ[F] B.one X
  D := TensorProduct.map A.D LinearMap.id + TensorProduct.map LinearMap.id B.D
  D_D {X} t := by
    induction t using TensorProduct.inductionOn with
    | tmul a b =>
      simp [twice_zero]
    | add u v hu hv =>
      rw [map_add, map_add, hu, hv, zero_add]
  D_one _ := by simp
  res f := TensorProduct.map (A.res f) (B.res f)
  res_one _ := by simp
  res_comp f g t := by
    induction t using TensorProduct.inductionOn with
    | tmul a b => simp [Test.res_comp]
    | add u v hu hv => rw [map_add, map_add, map_add, hu, hv]
  res_id t := by
    induction t using TensorProduct.inductionOn with
    | tmul a b => simp
    | add u v hu hv => rw [map_add, hu, hv]
  D_res f t := by
    induction t using TensorProduct.inductionOn with
    | tmul a b => simp
    | add u v hu hv => rw [map_add, map_add, map_add, map_add, hu, hv]
  s := TensorProduct.map A.s LinearMap.id + TensorProduct.map A.e B.s
  e := TensorProduct.map A.e B.e
  s_one _ := by simp
  e_scalar {m} t := by
    induction t using TensorProduct.inductionOn with
    | tmul a b =>
      obtain ⟨x, hx⟩ := A.e_scalar a
      obtain ⟨y, hy⟩ := B.e_scalar b
      exact ⟨x * y, by rw [TensorProduct.map_tmul, hx, hy, TensorProduct.smul_tmul_smul]⟩
    | add u v hu hv =>
      obtain ⟨x, hx⟩ := hu
      obtain ⟨y, hy⟩ := hv
      exact ⟨x + y, by rw [map_add, hx, hy, add_smul]⟩
  contract {m} t := by
    induction t using TensorProduct.inductionOn with
    | tmul a b =>
      simp only [LinearMap.add_apply, TensorProduct.map_tmul, LinearMap.id_coe, id_eq, map_add,
        Test.e_D, Test.D_e, TensorProduct.zero_tmul, zero_add, add_zero]
      calc
        _ = (A.s (A.D a) + A.D (A.s a)) ⊗ₜ[F] b +
              A.e a ⊗ₜ[F] (B.s (B.D b) + B.D (B.s b)) +
              (A.s a ⊗ₜ[F] B.D b + A.s a ⊗ₜ[F] B.D b) := by
            rw [TensorProduct.add_tmul, TensorProduct.tmul_add]
            ac_rfl
        _ = _ := by rw [A.contract, B.contract, twice_zero, add_zero,
            TensorProduct.add_tmul, TensorProduct.tmul_add, add_assoc, ← add_assoc _ _ (_ ⊗ₜ[F] _),
            twice_zero, zero_add]
    | add u v hu hv =>
      rw [map_add, map_add, map_add, map_add, add_add_add_comm, hu, hv,
        map_add, add_add_add_comm]

variable {A B : Test} {X Y : SSet.{0}}

theorem tensor_D (a : A.V X) (b : B.V X) :
    (A.tensor B).D (a ⊗ₜ[F] b) = A.D a ⊗ₜ[F] b + a ⊗ₜ[F] B.D b := rfl

theorem tensor_res (f : X ⟶ Y) (a : A.V Y) (b : B.V Y) :
    (A.tensor B).res f (a ⊗ₜ[F] b) = A.res f a ⊗ₜ[F] B.res f b := rfl

theorem tensor_s {m} (a : A.V (Simplex m)) (b : B.V (Simplex m)) :
    (A.tensor B).s (a ⊗ₜ[F] b) = A.s a ⊗ₜ[F] b + A.e a ⊗ₜ[F] B.s b := rfl

end Test

end TopologyByExample.CellLike
