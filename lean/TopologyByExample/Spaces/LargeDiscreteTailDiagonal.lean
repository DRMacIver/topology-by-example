/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LargeDiscreteTail
public import TopologyByExample.Spaces.ContinuumComplements

/-!
# A small diagonal for the space with a large closed discrete tail

A set of size at most aleph-one omits all but continuum many of
the ground points, so it is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.LargeDiscreteTail

open Point

/-- Every subset of size at most aleph-one is closed. -/
theorem smallDiagonal : SmallDiagonal Point := by
  apply SmallDiagonal.of_closed_alephOne
  intro A ha
  apply isOpen_compl_iff.mp
  intro _
  rw [preimage_compl]
  refine compl_mem_cocardinal_of_card_lt (Order.lt_succ_iff.mpr
    (le_trans ?_ (ha.trans aleph_one_le_continuum)))
  exact mk_le_of_injective (f := fun d : cell ⁻¹' A ↦ (⟨cell d, d.property⟩ : A))
    fun _ _ h ↦ Subtype.ext (cell.inj (congrArg Subtype.val h))

end TopologyByExample.LargeDiscreteTail
