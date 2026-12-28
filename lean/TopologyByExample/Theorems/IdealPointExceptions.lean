/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses

/-!
# Closed sets away from the nonisolated point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X]

/-- Closed sets of isolated points in a Lindelöf space are countable. -/
theorem countable_away {p : X} (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X))
    {S : Set X} (hc : IsClosed S) (hp : p ∉ S) : S.Countable := by
  refine hc.isLindelof.countable_of_isDiscrete
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  exact fun y hy ↦ ⟨{y}, hi y (fun e ↦ hp (e ▸ hy)),
    inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩

end AlmostDiscreteSpace

end TopologyByExample
