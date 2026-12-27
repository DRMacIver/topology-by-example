/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionStrategic
public import TopologyByExample.Theorems.EventualGroupable

/-!
# Groupable subcovers after countable deletions

The winning strategy yields eventual compact selections and hence
groupable ω-subcovers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X] [SigmaCompactSpace X]

/-- On the refinement of a σ-compact space every ω-cover contains
a groupable ω-subcover. -/
theorem groupable : SelectionPrinciples.OmegaChooseGroupable (CountableDeletion X) :=
  (EventualCompactSelection.of_strategy strategic_k_menger).groupable

end TopologyByExample.CountableDeletion
