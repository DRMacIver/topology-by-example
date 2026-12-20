/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Stable homeomorphisms of homogeneous metric continua

Both questions ask for a nonidentity homeomorphism fixing a nonempty open set pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.StableContinuumQuestions

/-- TBE-OP-4684 and TBE-OP-2933 have identical formulations. -/
theorem stable_iff :
    PearlTopologyProceedings1.PearlG16HomogeneousContinuumPrimitivelyStable ↔
      PearlTopologyProceedings2.Lewis85KennedyHomogeneousContinuumAdmitsNontrivialStableHomeo :=
  Iff.rfl

end TopologyByExample.OpenProblems.Resolved.StableContinuumQuestions
