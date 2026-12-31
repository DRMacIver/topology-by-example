/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Group
public import TopologyByExample.Theorems.TriangleGroups.Component

/-!
# A second action on seventeen letters

Send the group of the reflected base to the second triangle
group. On that group use the original pair of permutations.
Their action on a product thus detects a different kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Reflected

open Letters (Gamma)
open PermutedPower (N slot)

/-- The action on letters through the original second label. -/
def ρ : Deck →* Perm (Fin 17) := Letters.second_realizes.hom.comp right

theorem range_perm : ρ.range = Letters.G := by
  rw [← Letters.range_second]
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    exact ⟨right x, rfl⟩
  rintro _ ⟨y, rfl⟩
  obtain ⟨x, rfl⟩ := right_onto y
  exact ⟨x, rfl⟩

theorem transitive (i : Fin 17) : ∃ g, ρ g i = 2 := by
  have h : ∀ j : Fin 17, (Letters.b ^ ((2 - j) * 4 : Fin 17).val) j = 2 :=
    by decide +kernel
  have hm := Letters.G.pow_mem Letters.b_mem ((2 - i) * 4 : Fin 17).val
  rw [← range_perm] at hm
  obtain ⟨g, hg⟩ := hm
  exact ⟨g, by rw [hg]; exact h i⟩

theorem match_perm (g : Gamma) : ∃ d, ρ d = PermutedPower.ρ g := by
  rw [← MonoidHom.mem_range, range_perm, ← PermutedPower.range_label]
  exact ⟨g, rfl⟩

/-- The product of copies of the original group, permuted by the new action. -/
def φ : Deck →* MulAut N where
  toFun g := {
    toFun := fun x i ↦ x ((ρ g)⁻¹ i)
    invFun := fun x i ↦ x (ρ g i)
    left_inv := by intro x; funext i; simp
    right_inv := by intro x; funext i; simp
    map_mul' := fun _ _ ↦ rfl }
  map_one' := by
    apply MulEquiv.ext
    intro x
    funext i
    change x ((ρ 1)⁻¹ i) = x i
    rw [map_one, inv_one, Perm.one_apply]
  map_mul' := by
    intro g h
    apply MulEquiv.ext
    intro x
    funext i
    change x ((ρ (g * h))⁻¹ i) = x ((ρ h)⁻¹ ((ρ g)⁻¹ i))
    rw [map_mul, mul_inv_rev, Perm.mul_apply]

theorem φ_apply (g x i) : φ g x i = x ((ρ g)⁻¹ i) := rfl

theorem permute_slot (g i x) : φ g (slot i x) = slot (ρ g i) x := by
  funext j
  simp only [φ_apply, PermutedPower.slot_apply, Perm.inv_eq_iff_eq]

/-- The fundamental group of the total space. -/
abbrev TotalGroup := N ⋊[φ] Deck

/-- Stabilizer of the chosen letter. -/
def Letter : Subgroup Deck := (MulAction.stabilizer (Perm (Fin 17)) (2 : Fin 17)).comap ρ

theorem mem_letter (g : Deck) : g ∈ Letter ↔ ρ g 2 = 2 := Iff.rfl

end TopologyByExample.TriangleGroups.Reflected
