/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.LevelRefinementGames
public import TopologyByExample.Spaces.LevelRefinementBeta

/-!
# A metacompact Markov k-Menger space without k-Rothberger selection

Use a splitting level function on βℕ with all principal ultrafilters
at height zero. Its permitted deletions have point-finite open expansions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.LevelRefinement

open FrontierMined TopologyByExample.LevelRefinement

/-- TBE-OP-11432. Use the refinement whose isolated points remain dense. -/
theorem triple717 : RankedTriple0717 := by
  let f : ℕ → ℕ := fun _ ↦ 0
  have hs := Beta.splits_height f
  exact ⟨Space (Beta.height f), inferInstance, Beta.not_kRothberger hs, markov hs, metacompact⟩

end TopologyByExample.OpenProblems.Resolved.LevelRefinement
