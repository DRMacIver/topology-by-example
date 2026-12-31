/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.ProfileTwistDetermine
import TopologyByExample.OpenProblems.Resolved.ProfileTwistNegative
import TopologyByExample.OpenProblems.Resolved.ProfileUltraLimits
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A determined abelian group with undetermined square

A single precompact group with two generators gives negative answers
to both product questions.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedDetermination


/-- A determined precompact abelian group need not have determined square. -/
public theorem op2009 : ¬ TopologicalGroups.ComfortDeterminedGroupSquareDetermined := by
  intro h
  obtain ⟨p⟩ := parameters
  exact p.not_determined_square
    (h p.G inferInstance p.determined.2.1 (UltraWords.precompact p.G) p.determined)

/-- A binary product of determined groups need not be determined. -/
public theorem op1963 : ¬ Opit2Ch38To55.ComfortProductOfTwoDeterminedGroupsDetermined := by
  intro h
  obtain ⟨p⟩ := parameters
  exact p.not_determined_square (h p.G p.G p.determined p.determined)

assert_standard_axioms op2009
assert_standard_axioms op1963

end TopologyByExample.OpenProblems.Resolved.TwistedDetermination
