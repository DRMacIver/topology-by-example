/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-!
# TBE-OP-5143: a countable non-compact $C$-space ($T_0$) that is not a $B$-space

The statement asks for a countable non-compact $T_0$ $C$-space that is not a $B$-space. The answer
is yes: the rationals with the upper topology `Topology.WithUpper ℚ` are countable and $T_0$, form
a $C$-space (every `x` in an open set lies in `Ioi y ⊆ Ici y` for some smaller `y` in the set),
are not a $B$-space (no principal upper set `Ici y` is open), and are not compact (the open rays
`Ioi q` have no finite subcover). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5143

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5143: `Topology.WithUpper ℚ` is a countable non-compact $T_0$ $C$-space that is not a
$B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x025NotBSpaceAndCSpaceAndNotCompactAndCountable :=
  ⟨UpperRat, inferInstance,
    UpperRat.not_bSpace,
    UpperRat.cSpace,
    UpperRat.not_compactSpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5143
