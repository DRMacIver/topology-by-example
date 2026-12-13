/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
public import TopologyByExample.Spaces.RealsContinuumPower

/-!
# TBE-OP-5028: strongly locally homogeneous, Hausdorff, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable`.
The witness is the continuum power of the real line `RealsContinuumPower := unitInterval → ℝ`.
It is Hausdorff, fails to be first-countable and hence is not metrizable, and is strongly locally
homogeneous by `RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real`. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5028

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5028 holds, witnessed by `RealsContinuumPower`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable :=
  ⟨RealsContinuumPower, inferInstance,
    not_metrizableSpace_of_not_firstCountable RealsContinuumPower.not_firstCountableTopology,
    RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real unitInterval,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5028
