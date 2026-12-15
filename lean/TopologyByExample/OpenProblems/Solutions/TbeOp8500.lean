/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.SeparableRigidCW

/-!
# A separable rigid CW-complex that is not countable dense homogeneous (TBE-OP-8500)

The separable rigid CW-complex `TopologyByExample.SeparableRigidCW.Pt` is not countable dense
homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8500

/-- TBE-OP-8500: a separable rigid CW-complex is not countable dense homogeneous. -/
theorem curated100Frontier8500 : Curated100Frontier8500 :=
  ⟨SeparableRigidCW.Pt, inferInstance, inferInstance, SeparableRigidCW.rigidSpace,
    SeparableRigidCW.notCountableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8500
