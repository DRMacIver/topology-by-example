/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Orbits
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# Rational chains on a set of orbits

Use any concrete model of the orbit set. For a twisted equivariant
integral map, push each image down to that model and extend scalars
to the rationals. The resulting map intertwines the two projections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

/-- Rational chains on a set of generators. -/
abbrev V (S : Type) := S →₀ ℚ

variable {G S T A B : Type} [Group G] [MulAction G S] [MulAction G T]

/-- A presentation of the orbit set by representatives in the given type. -/
structure Projection (G S A : Type) [Group G] [MulAction G S] where
  /-- Orbit label of a generator. -/
  label : S → A
  /-- A lift of every label. -/
  lift : A → S
  /-- The chosen lift has the given label. -/
  section_eq : ∀ a, label (lift a) = a
  /-- Two labels agree exactly on each orbit. -/
  orbit : ∀ x y, label x = label y ↔ ∃ g : G, g • y = x

/-- Extension of coefficients on free abelian groups. -/
def rational : Ch S →ₗ[ℤ] V S :=
  Finsupp.mapRange.linearMap (Int.castAddHom ℚ).toIntLinearMap

theorem rational_apply (z : Ch S) (s : S) : rational z s = (z s : ℚ) := rfl

@[simp] theorem rational_atom (s : S) : rational (atom s) = Finsupp.single s 1 := by
  simp only [rational, atom, Finsupp.mapRange.linearMap_apply, AddMonoidHom.coe_toIntLinearMap,
    Int.coe_castAddHom, Finsupp.mapRange_single, Int.cast_one]

namespace Projection

/-- Use the orbit quotient itself as labels. -/
def canonical (G S : Type) [Group G] [MulAction G S] : Projection G S (Orbits G S) where
  label := orbitOf G
  lift := Quotient.out
  section_eq := Quotient.out_eq
  orbit := orbitOf_eq G

variable (P : Projection G S A) (Q : Projection G T B)

/-- Push to the orbit complex with rational coefficients. -/
def put : Ch S →ₗ[ℤ] V A := rational.comp (push P.label)

@[simp] theorem put_atom (x : S) : P.put (atom x) = Finsupp.single (P.label x) 1 := by
  simp [put]

theorem put_smul (g : G) (z : Ch S) : P.put (push (g • ·) z) = P.put z := by
  suffices P.put.comp (push (g • ·)) = P.put from DFunLike.congr_fun this z
  apply on_atoms
  intro x
  rw [LinearMap.comp_apply, push_atom, put_atom, put_atom, (P.orbit _ _).mpr ⟨g, rfl⟩]

/-- Descend an integral linear map on generators. -/
def down (f : Ch S →ₗ[ℤ] Ch T) : V A →ₗ[ℚ] V B :=
  Finsupp.linearCombination ℚ fun a ↦ Q.put (f (atom (P.lift a)))

theorem down_single (f : Ch S →ₗ[ℤ] Ch T) (a : A) :
    P.down Q f (Finsupp.single a 1) = Q.put (f (atom (P.lift a))) := by
  rw [down, Finsupp.linearCombination_single, one_smul]

theorem down_put {φ : G → G} (f : Ch S →ₗ[ℤ] Ch T)
    (h : ∀ (g : G) z, f (push (g • ·) z) = push (φ g • ·) (f z)) (z) :
    P.down Q f (P.put z) = Q.put (f z) := by
  induction z using chain_induction with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | term x k =>
    obtain ⟨g, hg⟩ := (P.orbit _ _).mp (P.section_eq (P.label x))
    simp only [map_zsmul, put_atom, down_single, ← hg, ← push_atom, h, put_smul]

theorem ext {M : Type} [AddCommGroup M] [Module ℚ M] {f g : V A →ₗ[ℚ] M}
    (h : ∀ z, f (P.put z) = g (P.put z)) : f = g := by
  apply Finsupp.lhom_ext
  intro a b
  have he := h (atom (P.lift a))
  rw [put_atom, P.section_eq] at he
  rw [show Finsupp.single a b = b • (Finsupp.single a 1 : V A) by
    rw [Finsupp.smul_single, smul_eq_mul, mul_one], map_smul, map_smul, he]

end Projection

end TopologyByExample.OrbitLefschetz
