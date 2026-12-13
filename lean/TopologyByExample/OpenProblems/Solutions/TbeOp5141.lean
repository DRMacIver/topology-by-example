/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-!
# TBE-OP-5141: a countable core-compact $T_0$ space that is neither Scott nor prespectral

The statement asks for a countable core-compact $T_0$ space that neither carries the Scott
topology of its specialisation order nor has a basis of compact open sets. The answer is yes: take
`Topology.WithUpper ℚ × OnePoint ℕ`. Both factors are countable, $T_0$, and locally compact, so
the product is core-compact; `Topology.WithUpper ℚ` is not prespectral and `OnePoint ℕ` is not
Scott (its point at infinity is Scott-open but not open), and both properties reflect to factors.
A short argument from the library's product transfers; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5141

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

/-- TBE-OP-5141: `Topology.WithUpper ℚ × OnePoint ℕ` is a countable core-compact $T_0$ space that
is neither Scott nor prespectral. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x023NotScottAndCoreCompactAndNotCompactOpeHF5C9BF :=
  haveI : LocallyCompactSpace UpperRat := UpperRat.locallyCompactSpace
  haveI : LocallyCompactSpace (UpperRat × OnePoint ℕ) :=
    locallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  haveI : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  ⟨UpperRat × OnePoint ℕ, inferInstance,
    fun h ↦ UpperRat.not_prespectralSpace (prespectralSpace_prod_iff.1 h).1,
    coreCompactSpace_of_locallyCompactSpace,
    inferInstance,
    fun _ ↦ onePointNat_not_scottTopologySpace
      (scottTopologySpace_of_prod_right (X := UpperRat) (Y := OnePoint ℕ)),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5141
