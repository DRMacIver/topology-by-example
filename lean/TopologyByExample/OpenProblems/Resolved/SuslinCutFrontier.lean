/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.SuslinLine
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures

/-!
# The Suslin line as a cut-point space

In the witness for rank 353 of the ranked triples, the two nonempty open
rays at each point separate the puncture. Nonseparability leaves a
nondegenerate interval disjoint from any prescribed countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-11335 under the existence of a normal binary Souslin tree. -/
public theorem suslinCutFrontier (h : SuslinLine.ExistsBinarySouslinTree) :
    FrontierMined.RankedTriple0353 := by
  refine ⟨SuslinLine.Space h, inferInstance, SuslinLine.countableChainCondition h, ?_,
    Theorems.DispersionSetOnlyMainClosures.suslinLine_not_hasCountableDispersionSet h⟩
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_lt p
  obtain ⟨b, hb⟩ := exists_gt p
  exact BookOrderTopology.not_isPreconnected_punctured ha hb

end TopologyByExample.OpenProblems.Solutions
