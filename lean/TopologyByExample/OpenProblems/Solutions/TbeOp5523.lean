/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp5525
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5523: the iterated sine continuum admits no compatible group structure

Translations make a topological group homogeneous, whereas the sine continuum has both
cut points and non-cut points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5523

open PolishSpaces SineInsertionConstruction FrontierMined

/-- No topological group has the iterated sine continuum as its underlying space. -/
theorem disproved :
    ¬PartialMatchArclessHereditarilyDecomposableContinuumHasAdmitsTopologicalGH5A1093 :=
  fun h ↦ by
    have : AdmitsTopologicalGroupStructure Space := h
    have : BihomogeneousSpace Space := admitsTopologicalGroupStructure_bihomogeneous
    exact TbeOp5525.disproved (bihomogeneous_homogeneous (X := Space))

end TopologyByExample.OpenProblems.Solutions.TbeOp5523
