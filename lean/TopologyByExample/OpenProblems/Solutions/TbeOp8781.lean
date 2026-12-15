/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.RealPowerNotCompletelyNormal
public import TopologyByExample.Theorems.PolishSpacesExamples
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# A simply connected topological group that is not completely normal (TBE-OP-8781)

The power `ℝ^I` (`I` the unit interval) is a topological vector space, so it is contractible and
its addition makes it a topological group; it is not completely normal
(`TopologyByExample.not_completelyNormalSpace_realPower`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8781

/-- TBE-OP-8781 has a positive answer: `ℝ^𝔠` is a simply connected topological group that is
not completely normal. -/
theorem curated100Frontier8781 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8781 :=
  ⟨I → ℝ, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup, inferInstance,
    not_completelyNormalSpace_realPower⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp8781
