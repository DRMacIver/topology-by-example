/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.CountableDeletionApex

/-!
# A sequentially discrete space with a dispersion point

The countable-deletion space with an apex, `TopologyByExample.CountableDeletionApex`,
is nontrivial, has a dispersion point and is sequentially discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologyByExample.CountableDeletionApex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6653

/-- The example answers TBE-OP-6653 affirmatively. -/
theorem op6653 : FrontierMined.Curated100Frontier6653 :=
  ⟨CountableDeletionApex, inferInstance, nontrivial, hasDispersionPoint, sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6653
