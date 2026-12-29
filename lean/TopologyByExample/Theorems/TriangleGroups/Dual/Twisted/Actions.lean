/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Chains
public import Mathlib.Algebra.Module.Torsion.Free
public import Mathlib.Algebra.Module.LinearMap.End

/-!
# Integral actions on abelian groups

Use explicit actions to pass between a group and its quotients.
Both invariant subgroups and quotients by invariant subgroups
inherit actions by linear maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G A B : Type} [Group G] [AddCommGroup A] [AddCommGroup B]

/-- A left action on an abelian group, written as a homomorphism. -/
abbrev Rep (G A : Type) [Group G] [AddCommGroup A] := G →* Module.End ℤ A

/-- Equivariance on individual elements. -/
def Equivariant (a : Rep G A) (b : Rep G B) (f : A →ₗ[ℤ] B) : Prop :=
  ∀ g x, f (a g x) = b g (f x)

variable (a : Rep G A)

theorem act_one (x) : a 1 x = x := by rw [map_one]; rfl

theorem act_mul (g h x) : a (g * h) x = a g (a h x) := by rw [map_mul]; rfl

theorem act_inv (g x) : a g⁻¹ (a g x) = x := by rw [← act_mul, inv_mul_cancel, act_one]

theorem act_inv' (g x) : a g (a g⁻¹ x) = x := by rw [← act_mul, mul_inv_cancel, act_one]

theorem act_injective (g) : Function.Injective (a g) :=
  Function.LeftInverse.injective (act_inv a g)

/-- Restriction to an invariant submodule. -/
def restrict (U : Submodule ℤ A) (h : ∀ g, ∀ x ∈ U, a g x ∈ U) : Rep G U where
  toFun g := ((a g).comp U.subtype).codRestrict U fun x ↦ h g x.val x.property
  map_one' := LinearMap.ext fun x ↦ Subtype.ext (act_one a x.val)
  map_mul' g k := LinearMap.ext fun x ↦ Subtype.ext (act_mul a g k x.val)

/-- The action on the quotient by an invariant submodule. -/
def quotient (U : Submodule ℤ A) (h : ∀ g, ∀ x ∈ U, a g x ∈ U) : Rep G (A ⧸ U) where
  toFun g := U.mapQ U (a g) (fun _ hx ↦ h g _ hx)
  map_one' := by
    apply LinearMap.ext
    intro x
    obtain ⟨x, rfl⟩ := U.mkQ_surjective x
    exact congrArg U.mkQ (act_one a x)
  map_mul' g k := by
    apply LinearMap.ext
    intro x
    obtain ⟨x, rfl⟩ := U.mkQ_surjective x
    exact congrArg U.mkQ (act_mul a g k x)

theorem quotient_mk (U : Submodule ℤ A) (h) (g x) :
    quotient a U h g (U.mkQ x) = U.mkQ (a g x) := rfl

/-- Multiples of a fixed integer. -/
def multiples (A : Type) [AddCommGroup A] (m : ℤ) : Submodule ℤ A :=
  LinearMap.range (m • LinearMap.id : Module.End ℤ A)

/-- Reduction modulo a fixed integer. -/
abbrev Modulo (A : Type) [AddCommGroup A] (m : ℤ) := A ⧸ multiples A m

/-- Natural projection to the reduction. -/
abbrev reduce (A : Type) [AddCommGroup A] (m : ℤ) : A →ₗ[ℤ] Modulo A m := (multiples A m).mkQ

theorem reduce_zero (m : ℤ) (x : A) : reduce A m x = 0 ↔ ∃ y, m • y = x :=
  Submodule.Quotient.mk_eq_zero _

theorem reduce_smul (m : ℤ) (x : A) : reduce A m (m • x) = 0 :=
  (reduce_zero _ _).mpr ⟨x, rfl⟩

/-- Action on the reduction. -/
def reduced (m : ℤ) : Rep G (Modulo A m) :=
  quotient a _ fun g _ ⟨y, hy⟩ ↦ ⟨a g y, by
    rw [← hy]
    exact (map_smul (a g) m y).symm⟩

theorem reduced_apply (m g x) : reduced a m g (reduce A m x) = reduce A m (a g x) := rfl

end TopologyByExample.TriangleGroups.Dual.Twisted
