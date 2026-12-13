/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-!
# TBE-OP-5121: a countable locally compact $T_0$ space that is neither a $C$-space nor prespectral

The statement asks for a countable $T_0$ locally compact space that is not a $C$-space and does
not have a basis of compact open sets. The answer is yes: take the product of the rationals with
the upper topology `Topology.WithUpper ℚ` and `OnePoint ℕ`. Both factors are countable, $T_0$, and
locally compact; `Topology.WithUpper ℚ` is not prespectral and `OnePoint ℕ` is not a $C$-space,
and both properties reflect to factors. A short argument from the library's product transfers; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5121

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5121: `Topology.WithUpper ℚ × OnePoint ℕ` is a countable locally compact $T_0$ space
that is neither a $C$-space nor prespectral. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x002NotCSpaceAndLocallyCompactAndNotCompacHA6B520 :=
  haveI : LocallyCompactSpace UpperRat := UpperRat.locallyCompactSpace
  haveI : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  ⟨UpperRat × OnePoint ℕ, inferInstance,
    fun h ↦ onePointNat_not_cSpace (cSpace_prod_iff.1 h).2,
    fun h ↦ UpperRat.not_prespectralSpace (prespectralSpace_prod_iff.1 h).1,
    inferInstance,
    locallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5121
