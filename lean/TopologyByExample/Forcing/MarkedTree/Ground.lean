/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Guess
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Constructible.DiamondStat.Model

/-!
# A ground for the marked tree iteration

Ordinary diamond provides the labels. The stronger guessing principle on
stationary sets gives the bookkeeping for the stages acting on small relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree

/-- A constructible ground with diamond and a book for guessing small relations. -/
theorem exists_ground :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ DiamondIn M.carrier ∧ Nonempty (FarRelationRows.Book M) := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  exact ⟨M, gchIn_of_satisfies_axL hL, diamondIn_of_satisfies_axL hL,
    FarRelationRows.exists_book M hD⟩

end TopologyByExample.Forcing.MarkedTree
