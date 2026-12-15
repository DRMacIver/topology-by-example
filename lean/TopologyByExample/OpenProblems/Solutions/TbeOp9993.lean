/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.Solutions.TbeOp10459

/-!
# A scattered space with the fixed-point property that is not contractible (TBE-OP-9993)

The fourteen-point finite model of the circle `circleFppCode` has the fixed-point property and is
not contractible (`TopologyByExample.OpenProblems.Solutions.TbeOp10459.CircleModel`). In a finite
space with the topology of upper sets a maximal point of a nonempty set is isolated in it, so
the space is scattered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologyByExample.FinitePoset TopologyByExample.FinitePoset.MapSearch.Examples
open TopologyByExample.OpenProblems.Solutions.TbeOp10459

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9993

/-- TBE-OP-9993: a fourteen-point finite model of the circle has the fixed-point property, is
scattered, and is not contractible. -/
theorem curated100Frontier9993 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9993 :=
  ⟨circleFppCode.Space, inferInstance, CircleModel.fixedPointProperty,
    CircleModel.scatteredSpace, CircleModel.not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9993
