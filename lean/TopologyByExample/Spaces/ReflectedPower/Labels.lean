/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Labels

/-!
# A second pair of labels of orders three and seven

These permutations of seventeen letters admit simultaneous reversal
by an even permutation. Their product has order thirteen, and two
short words give the successor and a consecutive three-cycle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Reflected

open Signature Letters

/-- Five cycles of length three. -/
def firstLabel : Perm (Fin 17) where
  toFun := ![8, 1, 2, 4, 12, 9, 10, 11, 16, 13, 14, 15, 3, 5, 6, 7, 0]
  invFun := ![16, 1, 2, 12, 3, 13, 14, 15, 0, 5, 6, 7, 4, 9, 10, 11, 8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- Two cycles of length seven. -/
def secondLabel : Perm (Fin 17) where
  toFun := ![16, 13, 14, 15, 3, 5, 6, 7, 0, 8, 1, 2, 4, 12, 9, 10, 11]
  invFun := ![8, 10, 11, 4, 12, 5, 6, 7, 9, 14, 15, 16, 13, 1, 2, 3, 0]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private theorem of_prime {σ : Perm (Fin 17)} {p : ℕ} (hp : p.Prime)
    (h : σ ^ p = 1) (h₀ : σ 1 ≠ 1 ∨ σ 0 ≠ 0) : orderOf σ = p := by
  have : Fact p.Prime := ⟨hp⟩
  exact orderOf_eq_prime h (by rintro rfl; simp at h₀)

theorem realizes : Realizes second firstLabel secondLabel :=
  ⟨of_prime (by decide) (by apply Equiv.ext; decide +kernel) (by decide +kernel),
   of_prime (by decide) (by apply Equiv.ext; decide +kernel) (by decide +kernel),
   of_prime (by decide) (by apply Equiv.ext; decide +kernel) (by decide +kernel)⟩

/-- The additional label map from the second triangle group. -/
abbrev σ := realizes.hom

theorem first_label : σ (second.rot 0) = firstLabel := realizes.left

theorem second_label : σ (second.rot 1) = secondLabel := realizes.right

theorem generates {H : Subgroup (Perm (Fin 17))}
    (hx : firstLabel ∈ H) (hy : secondLabel ∈ H) : G ≤ H := by
  refine Letters.generates ?_ ?_
  · have h : (secondLabel⁻¹ * firstLabel) ^ 2 = Letters.next := by
      apply Equiv.ext
      decide +kernel
    rw [← h]
    exact H.pow_mem (H.mul_mem (H.inv_mem hy) hx) 2
  · have h : (firstLabel⁻¹ * secondLabel * secondLabel * firstLabel * secondLabel⁻¹) ^ 20 =
        turn 0 1 2 := by
      apply Equiv.ext
      decide +kernel
    rw [← h]
    apply H.pow_mem
    repeat' first | assumption | apply H.mul_mem | apply H.inv_mem

theorem range_label : σ.range = G := by
  refine le_antisymm ?_ (generates ⟨_, first_label⟩ ⟨_, second_label⟩)
  rintro _ ⟨d, rfl⟩
  rw [Perm.mem_alternatingGroup]
  have h : Perm.sign.comp σ = 1 :=
    second.hom_ext (second.abelian_trivial _ _) (second.abelian_trivial _ _)
  exact DFunLike.congr_fun h d

end TopologyByExample.TriangleGroups.Reflected
