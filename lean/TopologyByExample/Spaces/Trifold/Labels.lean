/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Labels

/-!
# A triangle quotient with four disjoint three-cycles

A long cycle and a three-cycle supported on consecutive letters in
it certify surjectivity onto the alternating group. The label map
is faithful on the vertex rotations of the second triangle group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters

/-- Four disjoint three-cycles. -/
def A : Perm (Fin 17) where
  toFun := ![5, 6, 1, 3, 0, 4, 2, 7, 16, 9, 15, 10, 8, 13, 14, 11, 12]
  invFun := ![4, 2, 6, 3, 5, 0, 1, 7, 12, 9, 11, 15, 16, 13, 14, 10, 8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- Two disjoint seven-cycles. -/
def B : Perm (Fin 17) where
  toFun := ![4, 0, 2, 7, 8, 5, 1, 6, 3, 13, 14, 11, 16, 12, 9, 10, 15]
  invFun := ![1, 6, 2, 8, 0, 5, 7, 3, 4, 14, 15, 11, 13, 9, 10, 16, 12]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private theorem of_prime {σ : Perm (Fin 17)} {p : ℕ} (hp : p.Prime)
    (h : σ ^ p = 1) (h₀ : σ 1 ≠ 1 ∨ σ 0 ≠ 0) : orderOf σ = p := by
  have : Fact p.Prime := ⟨hp⟩
  exact orderOf_eq_prime h (by rintro rfl; simp at h₀)

theorem realizes : Realizes second A B :=
  ⟨of_prime (by decide) (by apply Equiv.ext; decide +kernel) (by decide +kernel),
   of_prime (by decide) (by apply Equiv.ext; decide +kernel) (by decide +kernel),
   of_prime (by decide) (by apply Equiv.ext; decide +kernel) (by decide +kernel)⟩

/-- The rigid label of the two repeated factors. -/
abbrev μ := realizes.hom

theorem generates {H : Subgroup (Perm (Fin 17))} (hx : A ∈ H) (hy : B ∈ H) : G ≤ H := by
  refine Letters.generates ?_ ?_
  · have h : B⁻¹ * B⁻¹ * A⁻¹ = Letters.next := by
      apply Equiv.ext
      decide +kernel
    rw [← h]
    exact H.mul_mem (H.mul_mem (H.inv_mem hy) (H.inv_mem hy)) (H.inv_mem hx)
  · have h : (A⁻¹ * B⁻¹ * A * B) ^ 14 = turn 0 1 2 := by
      apply Equiv.ext
      decide +kernel
    rw [← h]
    apply H.pow_mem
    repeat' first | assumption | apply H.mul_mem | apply H.inv_mem

theorem range_label : μ.range = G := by
  refine le_antisymm ?_ (generates ⟨_, realizes.left⟩ ⟨_, realizes.right⟩)
  rintro _ ⟨d, rfl⟩
  rw [Perm.mem_alternatingGroup]
  have h : Perm.sign.comp μ = 1 :=
    second.hom_ext (second.abelian_trivial _ _) (second.abelian_trivial _ _)
  exact DFunLike.congr_fun h d

end TopologyByExample.TriangleGroups.Trifold
