/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Labels
public import Mathlib.GroupTheory.SemidirectProduct

/-!
# The permutation action over the triangle manifold

Use the common alternating quotient to permute seventeen copies of the
fibre group. The stabilizer of the letter one will determine the cover
detecting torsion in the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters

/-- The common permutation label. -/
@[expose] def ρ : Gamma →* Perm (Fin 17) :=
  first_realizes.hom.comp (fibre.left _ _)

theorem range_label : ρ.range = Letters.G := by
  rw [← range_first]
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    exact ⟨x.val.1, rfl⟩
  · rintro _ ⟨a, rfl⟩
    obtain ⟨x, rfl⟩ := fibre.left_surj (range_first.trans range_second.symm).le a
    exact ⟨x, rfl⟩

theorem lift_label {p : Perm (Fin 17)} (hp : p ∈ Letters.G) : ∃ g, ρ g = p := by
  rwa [← range_label] at hp

theorem transitive (i : Fin 17) : ∃ g, ρ g i = 1 := by
  have ht : ∀ j : Fin 17, (b ^ ((1 - j) * 4 : Fin 17).val) j = 1 := by decide +kernel
  obtain ⟨g, hg⟩ := lift_label (Letters.G.pow_mem b_mem ((1 - i) * 4 : Fin 17).val)
  exact ⟨g, by rw [hg, ht]⟩

/-- The subgroup fixing letter one. -/
@[expose] def K : Subgroup Gamma where
  carrier := {x | ρ x 1 = 1}
  one_mem' := by simp
  mul_mem' {x y} hx hy := by
    change ρ (x * y) 1 = 1
    rw [map_mul, Perm.mul_apply, show ρ y 1 = 1 from hy, show ρ x 1 = 1 from hx]
  inv_mem' {x} hx := by
    change ρ x⁻¹ 1 = 1
    rw [map_inv, Perm.inv_eq_iff_eq, show ρ x 1 = 1 from hx]

theorem mem_K (g) : g ∈ K ↔ ρ g 1 = 1 := Iff.rfl

/-- Permutation of the factors of the power. -/
@[expose] def φ : Gamma →* MulAut (Fin 17 → Gamma) where
  toFun g := {
    toFun := fun x i ↦ x ((ρ g)⁻¹ i)
    invFun := fun x i ↦ x (ρ g i)
    left_inv := fun x ↦ by funext i; simp
    right_inv := fun x ↦ by funext i; simp
    map_mul' := fun _ _ ↦ rfl }
  map_one' := by
    apply MulEquiv.ext
    intro x
    funext i
    change x ((ρ 1)⁻¹ i) = x i
    rw [map_one, inv_one, Perm.one_apply]
  map_mul' g h := by
    apply MulEquiv.ext
    intro x
    funext i
    change x ((ρ (g * h))⁻¹ i) = x ((ρ h)⁻¹ ((ρ g)⁻¹ i))
    rw [map_mul, mul_inv_rev, Perm.mul_apply]

@[simp] theorem φ_apply (g x i) : φ g x i = x ((ρ g)⁻¹ i) := rfl

/-- The fundamental group of the permuted power bundle. -/
abbrev G := (Fin 17 → Gamma) ⋊[φ] Gamma

end PermutedPower

end TopologyByExample.TriangleGroups
