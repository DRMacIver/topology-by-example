/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.PuncturedRigidSquareSum

/-!
# A metrizable rigid space without a countable base

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6674

open PuncturedRigidSquareSum

/-- The sum of the boundary punctures of the rigid square answers TBE-OP-6674. -/
theorem op6674 : FrontierMined.Curated100Frontier6674 :=
  ⟨Space, inferInstance, metrizableSpace, rigidSpace, not_secondCountableTopology⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6674
