/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.SolenoidProducts

/-!
# TBE-OP-5455: a disconnected homogeneous Polish space that is not countable dense homogeneous

We prove
`PolishSpacesRowMUA3x104NotConnectedAndHomogeneousAndNotCountableDenseHomogeneous`
(in `FrontierMined`). The witness is `S × Bool`, two disjoint copies of the dyadic solenoid `S`: it
is disconnected, bihomogeneous as a product of bihomogeneous spaces, and not countable dense
homogeneous, because countable dense homogeneity would pass to the connected factor `S`, which is
not countable dense homogeneous by Ungar's theorem (it is connected, compact and not locally
connected). The facts used are proved in `Solutions/SolenoidProducts.lean`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5455

open TopologyByExample TopologyByExample.OpenProblems FrontierMined PolishSpaces
  Solutions.SolenoidProducts

/-- TBE-OP-5455 holds: the sum of two copies of the dyadic solenoid is a disconnected homogeneous
Polish space that is not countable dense homogeneous. -/
theorem proved :
    PolishSpacesRowMUA3x104NotConnectedAndHomogeneousAndNotCountableDenseHomogeneous :=
  ⟨S × Bool, inferInstance, inferInstance, solenoidBool_not_preconnected, solenoidBool_not_cdh,
    have := solenoidBool_bihomogeneous; bihomogeneous_homogeneous, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5455
