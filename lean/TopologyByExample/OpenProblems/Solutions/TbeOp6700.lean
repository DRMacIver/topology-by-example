/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.ListDispersion

/-!
# A dispersion point and failure of the fixed-point property

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700

/-- TBE-OP-6700. Deletion of the first word gives a fixed-point-free continuous self-map
of a countable T₁ space with a dispersion point. -/
theorem op6700 : FrontierMined.Curated100Frontier6700 :=
  ⟨ListDispersion.Space, inferInstance, inferInstance, inferInstance,
    ListDispersion.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700
