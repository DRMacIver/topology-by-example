/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Theorems.RothbergerArcs

/-!
# Paths in locally Hausdorff ω-Rothberger spaces

Rothberger selection suffices to force every path to be constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11326. Every locally Hausdorff ω-Rothberger space is totally path disconnected. -/
public theorem noRothbergerPaths : ¬ FrontierMined.RankedTriple0308 := by
  rintro ⟨X, t, hlocal, hω, hpath⟩
  exact hpath (@CoverGames.no_paths_locallyHausdorff X t hlocal
    (Classical.byContradiction (ForbiddenTriples.k13_4 X hω)))

end TopologyByExample.OpenProblems.Resolved
