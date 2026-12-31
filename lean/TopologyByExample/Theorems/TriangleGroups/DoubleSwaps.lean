/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Inverters

/-!
# Conjugates of the first involution

Products of two distinct anchored generators form double transpositions.
Two unused letters suffice to perform the conjugations inside the alternating group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Equiv.Perm Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters

private theorem first_type : a.cycleType = {2, 2} :=
  cycleType_swap_mul_swap_of_nodup (by decide : [(0 : Fin 17), 3, 7, 11].Nodup)

private theorem product_eq (i j : Fin 15) :
    letter i * letter j = swap 0 (label i) * swap 1 (label j) := by
  unfold letter turn
  rw [← mul_assoc, mul_swap_eq_swap_mul (swap (0 : Fin 17) 1) 1 (label i),
    mul_assoc _ (swap 0 1) (swap 0 1), swap_mul_self, mul_one, swap_apply_right,
    swap_apply_of_ne_of_ne (not_zero i) (not_one i)]

private theorem product_type (i j : Fin 15) (h : i ≠ j) :
    (letter i * letter j).cycleType = {2, 2} := by
  rw [product_eq]
  apply cycleType_swap_mul_swap_of_nodup
  simp [distinct.ne h, not_one, (not_zero i).symm, (not_one j).symm,
    (not_zero j).symm]

/-- Each pairwise quadratic relation involves a conjugate of the
involution in the first generating pair. -/
theorem product_conjugate (i j : Fin 15) (h : i ≠ j) :
    ∃ g ∈ G, g * a * g⁻¹ = letter i * letter j := by
  let x : G := ⟨a, a_mem⟩
  let y : G := ⟨letter i * letter j, G.mul_mem
    (letter_cycle i).mem_alternatingGroup (letter_cycle j).mem_alternatingGroup⟩
  have he : IsConj x y := by
    apply alternatingGroup.isConj_of
    · exact isConj_iff_cycleType_eq.mpr (first_type.trans (product_type i j h).symm)
    · change a.support.card + 2 ≤ Fintype.card (Fin 17)
      rw [← sum_cycleType, first_type]
      decide
  obtain ⟨g, hg⟩ := isConj_iff.mp he
  exact ⟨g, g.property, congrArg Subtype.val hg⟩

end Letters

end TopologyByExample.TriangleGroups
