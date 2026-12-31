/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Fibre

/-!
# Mapping out of the Seifert group

The braid and central power identities suffice to define a homomorphism.
This abstracts the relator calculation for the affine representation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open TopologyByExample.GroupCert

variable {G : Type*} [Group G] (A B : G)

/-- A representation of the Seifert group specified by generator images. -/
def braidMap (aba : A * B * A = B * A * B)
    (twist : (A * B) ^ 3 = A ^ 7) : braid.Group →* G := by
  let f (i : Fin braid.gens) := if i.val = 0 then A else B
  refine PresentedGroup.toGroup (f := f) ?_
  have h (s : ℕ) (hs : s < braid.gens) :
      FreeGroup.lift f (evalWord braid.gens [2 * s]) = f ⟨s, hs⟩ := by
    rw [evalWord_cons, letter_two_mul hs, evalWord_nil, mul_one, FreeGroup.lift_apply_of]
  have ha : FreeGroup.lift f (evalWord braid.gens [0]) = A := h 0 (by decide)
  have hb : FreeGroup.lift f (evalWord braid.gens [2]) = B := h 1 (by decide)
  rintro _ ⟨w, hw, rfl⟩
  change w ∈ [([0] ++ [2] ++ [0]) ++ invWord ([2] ++ [0] ++ [2]),
    powWord ([0] ++ [2]) 3 ++ invWord (powWord [0] 7)] at hw
  rcases List.mem_cons.mp hw with rfl | hw
  · simp only [evalWord_append, evalWord_invWord, map_mul, map_inv, ha, hb, aba, mul_inv_cancel]
  · obtain rfl := List.mem_singleton.mp hw
    simp only [evalWord_append, evalWord_invWord, evalWord_powWord, map_mul, map_inv, map_pow,
      ha, hb, twist, mul_inv_cancel]

variable (aba : A * B * A = B * A * B) (twist : (A * B) ^ 3 = A ^ 7)

theorem braidMap_a : braidMap A B aba twist a = A := by
  unfold a braidMap
  rw [braid.elem_gen (show 0 < braid.gens by decide), PresentedGroup.toGroup.of]
  rfl

theorem braidMap_b : braidMap A B aba twist b = B := by
  unfold b braidMap
  rw [braid.elem_gen (show 1 < braid.gens by decide), PresentedGroup.toGroup.of]
  rfl

end TopologyByExample.FinitePoset.SmallOrders.Seifert
