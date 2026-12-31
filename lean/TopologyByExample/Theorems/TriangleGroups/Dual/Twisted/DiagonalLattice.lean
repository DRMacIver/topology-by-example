/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Generators
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Cancellation
public import Mathlib.LinearAlgebra.Prod
public import Mathlib.Algebra.Module.Torsion.Prod

/-!
# A saturated diagonal for the rotation relations

Take the product of the three quotients by rotation-fixed vectors.
If the diagonal of a vector is divisible by an integer, the vector
is fixed modulo that integer by the first two rotations. Under
the coefficient conditions it too must be divisible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G A B : Type} [Group G] [AddCommGroup A] [AddCommGroup B]

theorem Saturated.quotient {d : A →ₗ[ℤ] B} (hd : Saturated d) :
    Module.IsTorsionFree ℤ (B ⧸ LinearMap.range d) := by
  apply Module.IsTorsionFree.of_smul_eq_zero
  intro m v hv
  obtain ⟨x, rfl⟩ := (LinearMap.range d).mkQ_surjective v
  by_cases hm : m = 0
  · exact Or.inl hm
  rw [← map_smul] at hv
  obtain ⟨y, hy⟩ := (Submodule.Quotient.mk_eq_zero _).mp hv
  exact Or.inr ((Submodule.Quotient.mk_eq_zero _).mpr (hd m hm x y hy))

/-- The submodule fixed by a group element. -/
def fixed (a : Rep G A) (g : G) : Submodule ℤ A := LinearMap.ker (a g - LinearMap.id)

theorem mem_fixed (a : Rep G A) (g x) : x ∈ fixed a g ↔ a g x = x :=
  sub_eq_zero

/-- Kill the vectors fixed by one element. -/
abbrev Complement (a : Rep G A) (g) := A ⧸ fixed a g

/-- Send a vector to its class modulo fixed vectors. -/
abbrev kill (a : Rep G A) (g) : A →ₗ[ℤ] Complement a g := (fixed a g).mkQ

theorem residue_fixed {a : Rep G A} {g v m x} (h : kill a g v = m • x) :
    reduced a (m : ℤ) g (reduce A m v) = reduce A m v := by
  obtain ⟨y, rfl⟩ := (fixed a g).mkQ_surjective x
  have he : v - m • y ∈ fixed a g := by
    apply (Submodule.Quotient.mk_eq_zero _).mp
    change kill a g _ = 0
    rw [map_sub, map_smul, h]
    exact sub_self _
  have e := congrArg (reduce A m) ((mem_fixed _ _ _).mp he)
  rw [← reduced_apply, map_sub, reduce_smul, sub_zero] at e
  exact e

variable [Module.IsTorsionFree ℤ A]

instance complement_torsionFree (a : Rep G A) (g) : Module.IsTorsionFree ℤ (Complement a g) := by
  apply Module.IsTorsionFree.of_smul_eq_zero
  intro m v hv
  obtain ⟨x, rfl⟩ := (fixed a g).mkQ_surjective v
  rw [← map_smul] at hv
  have he := (mem_fixed _ _ _).mp ((Submodule.Quotient.mk_eq_zero _).mp hv)
  rw [map_smul, ← sub_eq_zero, ← smul_sub, smul_eq_zero] at he
  exact he.imp_right (fun h ↦ (Submodule.Quotient.mk_eq_zero _).mpr
    ((mem_fixed _ _ _).mpr (sub_eq_zero.mp h)))

variable {t : Signature} (a : Rep t.D A)

/-- The three spaces of independent rotation parameters. -/
abbrev Triple :=
  Complement a (t.rot 0) × Complement a (t.rot 1) × Complement a (t.rot 2)

/-- The contribution of a single vector to the three relations. -/
def diagonal : A →ₗ[ℤ] Triple a :=
  (kill a (t.rot 0)).prod
    (((kill a (t.rot 1)).comp (a (t.rot 0)⁻¹)).prod
      ((kill a (t.rot 2)).comp (a (t.rot 0 * t.rot 1)⁻¹)))

/-- The universal group of values for a dual crossed homomorphism. -/
abbrev Parameters := Triple a ⧸ LinearMap.range (diagonal a)

theorem diagonal_saturated (h : Conditions a) : Saturated (diagonal a) := by
  intro m hm x y he
  have hu : reduced a m (t.rot 0) (reduce A m y) = reduce A m y :=
    residue_fixed (x := x.1) (congrArg Prod.fst he)
  have hv : reduced a m (t.rot 1) (reduce A m (a (t.rot 0)⁻¹ y)) =
      reduce A m (a (t.rot 0)⁻¹ y) :=
    residue_fixed (x := x.2.1) (congrArg (fun w ↦ w.2.1) he)
  have hinv : reduce A m (a (t.rot 0)⁻¹ y) = reduce A m y := by
    rw [← reduced_apply, ← hu, act_inv, hu]
  rw [hinv] at hv
  obtain ⟨z, hz⟩ := (reduce_zero _ _).mp (h.fixed m _ (fixed_of_generators _ hu hv))
  refine ⟨z, sub_eq_zero.mp ((smul_eq_zero_iff_right hm).mp ?_)⟩
  rw [smul_sub, ← map_smul, hz, he, sub_self]

theorem parameters_torsionFree (h : Conditions a) : Module.IsTorsionFree ℤ (Parameters a) :=
  (diagonal_saturated a h).quotient

end TopologyByExample.TriangleGroups.Dual.Twisted
