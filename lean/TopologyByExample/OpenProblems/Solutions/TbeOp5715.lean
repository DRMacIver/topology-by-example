/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.RealPowerStrongLocalHomogeneity

/-!
# TBE-OP-5715: the countable power of the real line is strongly locally homogeneous

We prove `FrontierMined.PartialMatchRealPowerHasStronglyLocallyHomogeneous`:
the space `ℕ → ℝ` is strongly locally homogeneous. It is the case `ι = ℕ` of
`RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real`: for every index type
`ι`, each open cylinder given by a sup-norm ball on finitely many coordinates carries
homeomorphisms fixing its complement that act transitively on it, built from tent-function
perturbations of the identity. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5715

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5715: the countable power of the real line is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchRealPowerHasStronglyLocallyHomogeneous :=
  RealPowerStrongLocalHomogeneity.stronglyLocallyHomogeneousSpace_pi_real ℕ

end TopologyByExample.OpenProblems.Solutions.TbeOp5715
