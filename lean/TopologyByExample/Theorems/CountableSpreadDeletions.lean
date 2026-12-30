/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# Right-separated sequences when countable sets are closed

Each countable initial segment can be removed from the open set that witnesses right
separation. The resulting open sets isolate the terms of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- When countable sets are closed, countable spread implies hereditary Lindelöfness. -/
theorem CountableSetsClosed.hereditarilyLindelof_of_countableSpread
    [CountableSetsClosed X] [CountableSpread X] : HereditarilyLindelofSpace X := by
  by_contra hn
  obtain ⟨x, U, ho, hx, hr⟩ :=
    OpenProblems.Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  have hi := OpenProblems.Solutions.MooreLSpace.injective_of_rightSeparated hx hr
  apply not_countable (α := OmegaOne)
  refine CountableSpread.countable_index x (fun a ↦ U a \ x '' Iio a)
    (fun a ↦ (ho a).sdiff (CountableSetsClosed.out _ ((OmegaOne.countable_Iio a).image x))) ?_
  intro a b
  constructor
  · rintro ⟨hb, hprev⟩
    exact le_antisymm (le_of_not_gt fun h ↦ hprev ⟨b, h, rfl⟩)
      (le_of_not_gt fun h ↦ hr a b h hb)
  · rintro rfl
    refine ⟨hx _, ?_⟩
    rintro ⟨b, hb, he⟩
    exact (ne_of_lt hb) (hi he)

end TopologyByExample
