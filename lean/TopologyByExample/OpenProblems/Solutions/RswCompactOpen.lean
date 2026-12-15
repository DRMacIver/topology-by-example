/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RSWHomeoGroup
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# TBE-OP-6006

The homeomorphism group of the Rubin–Schori–Walsh space is not a topological group in the
compact-open topology. The proof is in `TopologyByExample.Spaces.RSWHomeoGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RswCompactOpen

/-- TBE-OP-6006: the compact-open homeomorphism group of the Rubin–Schori–Walsh space is not a
topological group. -/
theorem disproved : ¬ CompactOpenQuestions.CompactOpenGroupRswSpace :=
  rswSpace_not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.RswCompactOpen
