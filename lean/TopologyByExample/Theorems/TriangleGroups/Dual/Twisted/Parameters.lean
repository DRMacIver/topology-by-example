/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.DiagonalLattice
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Affine

/-!
# A universal dual crossed homomorphism

The coordinate inclusions kill the fixed vectors at their rotations,
so the three norm relations hold. Passing to the quotient by the
diagonal imposes exactly the product relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {A B : Type} [AddCommGroup A] [AddCommGroup B] {t : Signature} (a : Rep t.D A)

/-- Coordinate inclusions for the three rotation parameters. -/
def slot : ∀ i : Fin 3, Complement a (t.rot i) →ₗ[ℤ] Triple a
  | 0 => LinearMap.id.prod 0
  | 1 => (0 : _ →ₗ[ℤ] _).prod (LinearMap.id.prod 0)
  | 2 => (0 : _ →ₗ[ℤ] _).prod ((0 : _ →ₗ[ℤ] _).prod LinearMap.id)

/-- The canonical values at the three rotations. -/
def value (i : Fin 3) : A →ₗ[ℤ] Parameters a :=
  (LinearMap.range (diagonal a)).mkQ.comp ((slot a i).comp (kill a (t.rot i)))

theorem value_norm (i) :
    norm (contra a (Parameters a)) (t.rot i) (t.n i) (value a i) = 0 := by
  apply LinearMap.ext
  intro x
  have h : kill a (t.rot i) (norm a (t.rot i) (t.n i) x) = 0 :=
    (Submodule.Quotient.mk_eq_zero _).mpr ((mem_fixed _ _ _).mpr
      (norm_fixed _ (t.rot_pow i) x))
  rw [norm_contra _ (t.rot_pow i), value, LinearMap.comp_apply, LinearMap.comp_apply, h,
    map_zero, map_zero, LinearMap.zero_apply]

theorem slot_sum (x) :
    slot a 0 (kill a (t.rot 0) x) +
      slot a 1 (kill a (t.rot 1) (a (t.rot 0)⁻¹ x)) +
      slot a 2 (kill a (t.rot 2) (a (t.rot 0 * t.rot 1)⁻¹ x)) = diagonal a x := by
  simp only [slot, diagonal, LinearMap.prod_apply, Function.prod, LinearMap.comp_apply,
    LinearMap.id_apply, LinearMap.zero_apply, Prod.mk_add_mk, add_zero, zero_add]

theorem universal_crossed :
    ∃ c, Crossed (contra a (Parameters a)) c ∧
      c (t.rot 0) = value a 0 ∧ c (t.rot 1) = value a 1 := by
  apply crossed_exists _ _ _ _ (value_norm a 0) (value_norm a 1) (value_norm a 2)
  apply LinearMap.ext
  intro x
  simp only [LinearMap.add_apply, contra_apply, value, LinearMap.comp_apply, LinearMap.zero_apply]
  rw [← map_add, ← map_add, slot_sum]
  exact (Submodule.Quotient.mk_eq_zero _).mpr ⟨x, rfl⟩

variable {a}

theorem Conditions.value_zero (h : Conditions a) {f : t.D → A →ₗ[ℤ] B}
    (hf : Crossed (contra a B) f) (i) :
    Twisted.fixed a (t.rot i) ≤ LinearMap.ker (f (t.rot i)) := by
  intro x hx
  obtain ⟨y, rfl⟩ := h.norms i x ((mem_fixed _ _ _).mp hx)
  rw [LinearMap.mem_ker, ← norm_contra _ (t.rot_pow i), hf.rotation i, LinearMap.zero_apply]

end TopologyByExample.TriangleGroups.Dual.Twisted
