/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Extension.Odd

/-!
# Double transpositions have a common square upstairs

The double transpositions form a single conjugacy class inside the
alternating group. Centrality and the exponent of the kernel give the
same square for every lift of every member of this class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Equiv.Perm Subgroup

namespace TopologyByExample.TriangleGroups.Extension

open Letters

variable {E : Type*} [Group E] {p : E →* Perm (Fin 17)} (h : Binary p)

private theorem first_type : a.cycleType = {2, 2} :=
  cycleType_swap_mul_swap_of_nodup (by decide : [(0 : Fin 17), 3, 7, 11].Nodup)

include h

theorem Binary.double_square {x u} (hu : p u = a) (hx : (p x).cycleType = {2, 2}) :
    x ^ 2 = u ^ 2 := by
  let m : G := ⟨a, a_mem⟩
  let n : G := ⟨p x, by rw [← h.onto]; exact ⟨_, rfl⟩⟩
  have he : IsConj m n := by
    apply alternatingGroup.isConj_of
    · exact isConj_iff_cycleType_eq.mpr (first_type.trans hx.symm)
    change a.support.card + 2 ≤ Fintype.card (Fin 17)
    rw [← sum_cycleType, first_type]
    decide
  obtain ⟨g, hg⟩ := isConj_iff.mp he
  obtain ⟨v, hv⟩ := h.lift g.property
  have hv' : p (v * u * v⁻¹) = p x := by
    rw [map_mul, map_mul, map_inv, hv, hu]
    exact congrArg Subtype.val hg
  have hz : p (u ^ 2) = 1 := by rw [map_pow, hu, ← order_a, pow_orderOf_eq_one]
  rw [← h.same_square hv', conj_pow, (h.shift hz v).eq, mul_inv_cancel_right]

theorem Binary.next_lift {z : E} (hz : p z = 1) (u : E) {b : Perm (Fin 17)}
    (hb : b ∈ G) (he : (p u * b) ^ 3 = 1) :
    ∃ v, p v = b ∧ (u * v) ^ 3 = z := by
  have hm : p u * b ∈ G :=
    G.mul_mem (by rw [← h.onto]; exact ⟨_, rfl⟩) hb
  obtain ⟨v, hv, hv'⟩ := h.odd_lift (by decide) hm he
  refine ⟨u⁻¹ * (v * z), ?_, ?_⟩
  · rw [map_mul, map_mul, map_inv, hv, hz, mul_one, inv_mul_cancel_left]
  rw [mul_inv_cancel_left, (h.shift hz v).mul_pow, hv', one_mul, pow_succ z, h.square hz,
    one_mul]

end TopologyByExample.TriangleGroups.Extension
