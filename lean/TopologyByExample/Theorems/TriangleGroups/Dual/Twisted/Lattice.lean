/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Orientation
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.Algebra.EuclideanDomain.Int

/-!
# Integral first homology of the surface complex

Take the edge cycles modulo the triangle boundaries. The quotient
is finitely generated and carries the natural triangle-group action.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t)

/-- Integral edge cycles. -/
abbrev Z := LinearMap.ker L.ends

/-- The edge-cycle inclusion. -/
abbrev inc : L.Z →ₗ[ℤ] L.F₁ := L.Z.subtype

/-- The triangle boundary as an edge cycle. -/
def bound : L.F₂ →ₗ[ℤ] L.Z := L.sides.codRestrict L.Z L.ends_sides

theorem inc_bound (x) : L.inc (L.bound x) = L.sides x := rfl

theorem ends_inc (z) : L.ends (L.inc z) = 0 := z.property

/-- First homology of the surface complex. -/
abbrev V := L.Z ⧸ LinearMap.range L.bound

/-- Projection to a homology class. -/
abbrev π : L.Z →ₗ[ℤ] L.V := (LinearMap.range L.bound).mkQ

theorem onto : Function.Surjective L.π := Submodule.mkQ_surjective _

theorem π_zero (z) : L.π z = 0 ↔ ∃ x, L.bound x = z :=
  Submodule.Quotient.mk_eq_zero _

theorem π_bound (x) : L.π (L.bound x) = 0 := (L.π_zero _).mpr ⟨x, rfl⟩

/-- Triangle-group action on edge cycles. -/
def zAct : Rep t.D L.Z :=
  restrict L.a₁ L.Z fun g x hx ↦ by
    change L.ends (L.a₁ g x) = 0
    rw [L.ends_equivariant, show L.ends x = 0 from hx, map_zero]

theorem inc_equivariant : Equivariant L.zAct L.a₁ L.inc := fun _ _ ↦ rfl

theorem bound_equivariant : Equivariant L.a₂ L.zAct L.bound :=
  fun g x ↦ Subtype.ext (L.sides_equivariant g x)

/-- Triangle-group action on first homology. -/
def action : Rep t.D L.V :=
  quotient L.zAct (LinearMap.range L.bound) fun g _ ⟨x, hx⟩ ↦
    ⟨L.a₂ g x, (L.bound_equivariant g x).trans (congrArg (L.zAct g) hx)⟩

theorem π_equivariant : Equivariant L.zAct L.action L.π := fun _ _ ↦ rfl

theorem action_ker (k : t.D) (hk : k ∈ L.K) (v) : L.action k v = v := by
  obtain ⟨z, rfl⟩ := L.onto v
  rw [← L.π_equivariant]
  exact congrArg L.π (Subtype.ext (orbitRep_kernel L.K k hk z.val))

theorem finite_lattice : Module.Finite ℤ L.V := by
  have : Module.Finite ℤ L.F₁ := by unfold F₁ Base Ch; infer_instance
  have : Module.Finite ℤ L.Z := Module.Finite.of_injective L.inc L.Z.subtype_injective
  exact Module.Finite.of_surjective L.π L.onto

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
