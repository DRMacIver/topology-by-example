/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionContinuous
import TopologyByExample.Theorems.CountableDeletionTransfer

/-!
# Regular open sets in countable-deletion refinements

When the original topology has no nonempty countable open sets,
the original and refined topologies have exactly the same regular
open sets. This specialises Theorem 2 in §4 of Njamcul and Pavlović,
On topology expansion using ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]
  (ho : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable)
include ho

/-- Countable deletions preserve the family of regular open sets. -/
theorem regular_open_iff (A : Set (CountableDeletion X)) :
    IsRegularOpen A ↔ IsRegularOpen (mk ⁻¹' A) := by
  have he (ha : IsOpen A) :
      interior (closure A) = out ⁻¹' interior (closure (mk ⁻¹' A)) := by
    exact CountableDeletionTransfer.regOpen ho ha
  constructor
  · intro h
    exact congrArg (preimage mk) ((he h.isOpen).symm.trans h)
  intro h
  exact (he (h.isOpen.preimage continuousOut)).trans (congrArg (preimage out) h)

end TopologyByExample.CountableDeletion
