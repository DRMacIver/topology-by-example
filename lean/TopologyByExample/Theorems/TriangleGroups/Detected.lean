/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.DoubleLetters
import Mathlib.Tactic.Group

/-!
# A class of order two in the letter stabilizer

Conjugate the first involution by a lift of a three-cycle centralizing
its label. The product with the old involution has trivial label and
nontrivial sign. Within the fibre product, a lift of the old involution
conjugates this product to its inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

open Signature Letters

private def shift : Perm (Fin 17) := swap 9 1 * swap 1 13

private theorem shift_mem : shift ∈ Letters.G := by
  rw [shift, Perm.mem_alternatingGroup, map_mul, Perm.sign_swap (by decide),
    Perm.sign_swap (by decide)]
  decide

private theorem shifted (z : first.D) (hz : first_realizes.hom z = shift) :
    ∃ w : first.D, first_realizes.hom w = 1 ∧
      flipLabel w (1, false) = (1, true) ∧
      first.rot 0 * w * (first.rot 0)⁻¹ = w⁻¹ := by
  let x := first.rot 0
  have hx : x = x⁻¹ := eq_inv_of_mul_eq_one_left
    (by rw [← sq]; exact first.rot_pow 0)
  refine ⟨z * x * z⁻¹ * x, ?_, ?_, ?_⟩
  · simp only [map_mul, map_inv, hz, x, Realizes.left]
    apply Equiv.ext
    decide +kernel
  · have h₁ : firstFlip (1, false) = (1, true) := by decide +kernel
    have h₂ : ∀ b, firstFlip (9, b) = (9, b) := by decide +kernel
    have he : (flipLabel z⁻¹ (1, true)).1 = 9 := by
      rw [forget, map_inv, hz]
      decide +kernel
    have hf : firstFlip (flipLabel z⁻¹ (1, true)) = flipLabel z⁻¹ (1, true) := by
      generalize flipLabel z⁻¹ (1, true) = v at he ⊢
      rcases v with ⟨i, b⟩
      change i = 9 at he
      rw [he, h₂]
    rw [map_mul, map_mul, map_mul, Perm.mul_apply, Perm.mul_apply, Perm.mul_apply,
      show flipLabel x = firstFlip from flip_left, h₁, hf, map_inv]
    simp
  · change x * (z * x * z⁻¹ * x) * x⁻¹ = (z * x * z⁻¹ * x)⁻¹
    rw [← mul_assoc x, mul_inv_cancel_right, mul_inv_rev, mul_inv_rev, mul_inv_rev,
      inv_inv, ← hx, mul_assoc z x z⁻¹]

theorem detected : ∃ t s : K, character t ≠ 1 ∧ s * t * s⁻¹ = t⁻¹ := by
  obtain ⟨z, hz⟩ := (show shift ∈ first_realizes.hom.range by rw [range_first]; exact shift_mem)
  obtain ⟨y, hy⟩ := (show a ∈ second_realizes.hom.range by rw [range_second]; exact a_mem)
  obtain ⟨w, hw, he, hf⟩ := shifted z hz
  let t : K := ⟨⟨(w, 1), hw.trans (map_one _).symm⟩, by
    change first_realizes.hom w 1 = 1; rw [hw]; rfl⟩
  let s : K := ⟨⟨(first.rot 0, y), first_realizes.left.trans hy.symm⟩, by
    change first_realizes.hom (first.rot 0) 1 = 1
    rw [Realizes.left]
    decide +kernel⟩
  refine ⟨t, s, ?_, ?_⟩
  · rw [character_apply]
    change (if (flipLabel w (1, false)).2 then (-1 : ℤˣ) else 1) ≠ 1
    rw [he]
    decide
  · apply Subtype.ext
    apply fibre.ext
    · exact hf
    · change y * 1 * y⁻¹ = (1 : second.D)⁻¹
      simp

end PermutedPower

end TopologyByExample.TriangleGroups
