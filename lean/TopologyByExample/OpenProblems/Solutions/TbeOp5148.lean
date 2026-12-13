/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-!
# TBE-OP-5148: a countable non-Baire $T_0$ $C$-space that is not a $B$-space

The statement asks for a countable non-Baire $T_0$ $C$-space that is not a $B$-space. The answer
is yes: the rationals with the upper topology `Topology.WithUpper ℚ` are countable and $T_0$, form
a $C$-space that is not a $B$-space, and fail the Baire property because the dense open rays
`Ioi (n : ℚ)` have empty intersection. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5148

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5148: `Topology.WithUpper ℚ` is a countable non-Baire $T_0$ $C$-space that is not a
$B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x031NotBSpaceAndCSpaceAndCountableAndNotBaire :=
  ⟨UpperRat, inferInstance,
    UpperRat.not_bSpace,
    UpperRat.not_baireSpace,
    UpperRat.cSpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5148
