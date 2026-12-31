/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CechCompleteCoordinates
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.CompactProductGames
import TopologyByExample.Theorems.Subspaces.Selection

/-!
# Countable subcovers of compact covers in Lindelöf Čech-complete spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.Alpha.Feathered

open CoverGames

/-- A closed embedding into a product of a second countable space with
a compact cube gives the countable subcover property for compact covers. -/
theorem compact_covers {X : Type*} [TopologicalSpace X] [CechCompleteSpace X]
    [LindelofSpace X] : CountableSubcover .compact X := by
  obtain ⟨f, hf⟩ := CechCompleteSpace.exists_closedEmbedding X
  have h : CountableSubcover .compact (ℕ → ℝ) :=
    Classical.byContradiction (ForbiddenTriples.k4_1 _ inferInstance)
  exact CountableSubcover.of_closedEmbedding hf (CompactProduct.countable_left h)

end TopologyByExample.Alpha.Feathered
