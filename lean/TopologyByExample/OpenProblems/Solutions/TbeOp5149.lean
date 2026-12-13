/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-!
# TBE-OP-5149: a countable Baire $T_0$ $C$-space that is not a $B$-space

The statement asks for a countable Baire $T_0$ $C$-space that is not a $B$-space. The answer is
yes: take the closed extension `ClosedExtension (Topology.WithUpper ℚ)`, which adjoins a top
point lying in every nonempty open set. By the library's closed-extension transfer theorems it is
Baire, countable, $T_0$, and a $C$-space, while remaining not a $B$-space. A short argument from
the library's closed-extension transfers; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5149

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5149: `ClosedExtension (Topology.WithUpper ℚ)` is a countable Baire $T_0$ $C$-space
that is not a $B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x032NotBSpaceAndCSpaceAndCountableAndBaire :=
  haveI : CSpace UpperRat := UpperRat.cSpace
  ⟨ClosedExtension UpperRat, inferInstance,
    fun h ↦ UpperRat.not_bSpace (ClosedExtension.bSpace_iff.1 h),
    ClosedExtension.baireSpace,
    ClosedExtension.cSpace_iff.2 inferInstance,
    ClosedExtension.countable_iff.2 inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5149
