/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.HairyInterval

/-!
# A perfectly normal space with the fixed-point property that is not radial (TBE-OP-10671)

The unit interval with a hair attached at each point `1 / (n + 1)`, with the final topology
(`TopologyByExample.HairyInterval.Pt`), has the fixed-point property, is perfectly normal and is
not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10671

open HairyInterval in
/-- TBE-OP-10671: there is a space with the fixed-point property that is perfectly normal and not
radial. -/
theorem curated100Frontier10671 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10671 :=
  ⟨Pt, inferInstance, fixedPointProperty, perfectlyNormalSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10671
