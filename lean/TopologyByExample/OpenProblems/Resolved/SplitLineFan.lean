/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Spaces.SplitLineFan
public import TopologyByExample.Theorems.AttachedLineLocal
public import TopologyByExample.Theorems.LeafBundle015

/-!
# A semiregular weakly first countable space without the second α property

Attaching lines gives semiregularity while preserving weak first countability.
The fourth α property would pass to the fan on the zero section.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SplitLineFan

open FrontierMined TopologyByExample.SplitLineFan

/-- TBE-OP-11357. The fan with lines attached fails even the fourth α property. -/
theorem triple473 : RankedTriple0473 := by
  have := weak
  refine ⟨AttachedLines Space, inferInstance, ?_, AttachedLines.semiregular, AttachedLines.weak⟩
  intro h
  have := Alpha.three_four (Alpha.two_three h)
  exact not_alphaFour Alpha.lines

end TopologyByExample.OpenProblems.Resolved.SplitLineFan
