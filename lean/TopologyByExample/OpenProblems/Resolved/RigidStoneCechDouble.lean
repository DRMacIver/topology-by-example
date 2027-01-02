/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.RigidSumStoneCech

/-!
# Doubling the compactification of a rigid sum

The countable sum of pairwise nonhomeomorphic rigid dendrites stays rigid in its
Stone–Čech compactification. The double admits independent swaps of individual
clopen components and a fixed-point-free swap of the two copies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.RigidStoneCechDouble

/-- TBE-OP-11546. The two copies can be swapped on any clopen piece. -/
public theorem op11546 : FrontierMined.HomeomorphismObstructionRowMUA11546 :=
  ⟨RigidSumStoneCechDouble, inferInstance, inferInstance,
    fun h ↦ RigidSumStoneCechDouble.not_countableHomeo ⟨have := h.out; inferInstance⟩,
    RigidSumStoneCechDouble.abelian, RigidSumStoneCechDouble.not_fixedPoint,
    RigidSumStoneCechDouble.not_cdh, inferInstance, inferInstance,
    RigidSumStoneCechDouble.not_metrizable⟩

end TopologyByExample.OpenProblems.Resolved.RigidStoneCechDouble
