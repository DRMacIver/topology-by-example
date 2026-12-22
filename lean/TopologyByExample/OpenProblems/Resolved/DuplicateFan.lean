/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.DuplicateFan

/-!
# Cover games on the Cantor duplicate with a fan point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.DuplicateFan

open TopologyByExample.DuplicateFan CoverGames FrontierMined

private theorem compact_game : Wins .compact .one .current Space :=
  Classical.byContradiction (ForbiddenTriples.k1_1 Space CompactTests.weak_sigma_hemi)

/-- TBE-OP-11291. The space admits a two-turn memory Menger strategy. -/
theorem triple147 : RankedTriple0147 := by
  have : SigmaRelative Space := sigmaRelative_of_sigmaCompact
  exact ⟨Space, inferInstance, markov_of_sigmaRelative.two, gdelta, large⟩

/-- TBE-OP-11390. The space is strategically k-Menger. -/
theorem triple590 : RankedTriple0590 :=
  ⟨Space, inferInstance, gdelta, compact_game.finite.strategic, large⟩

/-- TBE-OP-11470. The space is k-Rothberger. -/
theorem triple871 : RankedTriple0871 :=
  ⟨Space, inferInstance, gdelta, compact_game.strategic.selection, large⟩

end TopologyByExample.OpenProblems.Resolved.DuplicateFan
