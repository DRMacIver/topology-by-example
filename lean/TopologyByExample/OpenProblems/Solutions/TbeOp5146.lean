/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-!
# TBE-OP-5146: a countable non-coherent $T_0$ $C$-space that is not a $B$-space

The statement asks for a countable $T_0$ $C$-space that is neither a $B$-space nor coherent. The
answer is yes: take the product of `Topology.WithUpper ℚ` and `NonCoherentAlexandrovSpace`. Both
factors are countable $T_0$ $C$-spaces, so their product is a countable $T_0$ $C$-space; the first
factor is not a $B$-space and the second factor is not coherent, and both properties reflect to
factors. A short argument from the library's product transfers; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5146

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5146: `Topology.WithUpper ℚ × NonCoherentAlexandrovSpace` is a countable non-coherent
$T_0$ $C$-space that is not a $B$-space. -/
theorem proved :
  FrontierMined.NonHausdorffDomainTheoryRowMUA4x029NotBSpaceAndCSpaceAndNotCoherentAndCountable :=
  haveI : CSpace UpperRat := UpperRat.cSpace
  ⟨UpperRat × NonCoherentAlexandrovSpace, inferInstance,
    fun h ↦ UpperRat.not_bSpace (bSpace_prod_iff.1 h).1,
    cSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ NonCoherentAlexandrovSpace.not_coherentSpace
      (coherentSpace_of_prod_right (X := UpperRat) (Y := NonCoherentAlexandrovSpace)),
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5146
