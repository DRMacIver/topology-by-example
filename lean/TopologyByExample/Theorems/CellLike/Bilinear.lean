/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AcyclicModels
public import TopologyByExample.Theorems.CellLike.Tensor

/-!
# Operations of two arguments

Represent operations on pairs of systems by linear maps on their tensor
products. Symmetrization commutes with the differential and has square zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped TensorProduct

namespace Op

variable {A B : Test} {X Y : SSet.{0}}

/-- Form an operation from natural bilinear maps. -/
def ofBin (f : ∀ {X}, A.V X →ₗ[F] B.V X →ₗ[F] Co X)
    (h : ∀ {X Y} (g : X ⟶ Y) (a : A.V Y) (b : B.V Y),
      f (A.res g a) (B.res g b) = pull g (f a b)) : Op (A.tensor B) where
  app := TensorProduct.lift f
  natural g z := by
    induction z using TensorProduct.inductionOn with
    | tmul a b => exact h g a b
    | add u v hu hv => rw [map_add, map_add, hu, hv, map_add, map_add]

/-- Evaluation on two separate inputs. -/
def bin (T : Op (A.tensor B)) : A.V X →ₗ[F] B.V X →ₗ[F] Co X :=
  TensorProduct.curry T.app

variable (T U : Op (A.tensor B))

theorem bin_apply (a : A.V X) (b : B.V X) :
    T.bin a b = T.app (a ⊗ₜ[F] b) := rfl

theorem bin_res (f : X ⟶ Y) (a : A.V Y) (b : B.V Y) :
    T.bin (A.res f a) (B.res f b) = pull f (T.bin a b) :=
  T.natural f (a ⊗ₜ[F] b)

theorem bin_add (a : A.V X) (b : B.V X) :
    (T + U).bin a b = T.bin a b + U.bin a b := rfl

theorem bin_zero (a : A.V X) (b : B.V X) :
    (0 : Op (A.tensor B)).bin a b = 0 := rfl

theorem bin_boundary (a : A.V X) (b : B.V X) :
    T.boundary.bin a b = d (T.bin a b) + (T.bin (A.D a) b + T.bin a (B.D b)) := by
  rw [bin_apply, boundary_app, Test.tensor_D, map_add]
  rfl

theorem closed_iff :
    T.Closed ↔ ∀ ⦃X⦄ (a : A.V X) (b : B.V X), T.boundary.bin a b = 0 := by
  constructor
  · intro h X a b
    rw [bin_apply, boundary_app, h, twice_zero]
  · intro h X z
    induction z using TensorProduct.inductionOn with
    | tmul a b => exact eq_of_sum_zero (h a b)
    | add u v hu hv => rw [map_add, map_add, hu, hv, map_add, map_add]

theorem reduced_iff : T.Reduced ↔ ∀ X, T.bin (A.one X) (B.one X) = 0 := Iff.rfl

/-- Interchange the inputs. -/
def swap : Op (B.tensor A) :=
  ofBin T.bin.flip fun g a b ↦ T.bin_res g b a

theorem bin_swap (a : A.V X) (b : B.V X) : T.swap.bin b a = T.bin a b := rfl

theorem bin_swap_boundary (a : A.V X) (b : B.V X) :
    T.swap.boundary.bin b a = T.boundary.bin a b := by
  rw [bin_boundary, bin_swap, bin_swap, bin_swap, add_comm (T.bin a _), bin_boundary]

theorem bin_add_boundary (a : A.V X) (b : B.V X) :
    (T + U).boundary.bin a b = T.boundary.bin a b + U.boundary.bin a b := by
  simp only [bin_boundary, bin_add, map_add]
  ac_rfl

variable (V : Op (A.tensor A))

/-- Sum with the operation in reverse order. -/
def symm : Op (A.tensor A) := V + V.swap

theorem bin_symm (a b : A.V X) : V.symm.bin a b = V.bin a b + V.bin b a := rfl

theorem bin_symm_boundary (a b : A.V X) :
    V.symm.boundary.bin a b = V.boundary.bin a b + V.boundary.bin b a := by
  rw [symm, bin_add_boundary, bin_swap_boundary]

theorem reduced_symm : V.symm.Reduced := by
  rw [reduced_iff]
  exact fun _ ↦ twice_zero _

theorem symm_symm (a b : A.V X) : V.symm.symm.bin a b = 0 := by
  rw [bin_symm, bin_symm, bin_symm, add_comm (V.bin b a), twice_zero]

end Op

end TopologyByExample.CellLike
