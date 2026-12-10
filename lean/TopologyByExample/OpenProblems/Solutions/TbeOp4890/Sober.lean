/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.FirstCountableWellFilteredSober

/-!
# Thin wrapper re-exporting `FirstCountableWellFilteredSober` for TBE-OP-4890
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4890

/-- Every first-countable well-filtered space is quasi-sober. -/
theorem quasiSober_of_firstCountable_of_wellFiltered {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] [WellFilteredSpace X] : QuasiSober X :=
  TopologyByExample.FirstCountableWellFilteredSober.quasiSober_of_firstCountable_of_wellFiltered

end TopologyByExample.OpenProblems.Solutions.TbeOp4890
