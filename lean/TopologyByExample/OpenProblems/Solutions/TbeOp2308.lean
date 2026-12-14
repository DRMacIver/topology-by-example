/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Theorems.CpOmegaOneIsolatedTopRealcompact
import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Solution to `TBE-OP-2308` (Tkachuk Vol. 2, Open Problem 4.3.6)

Refutes `CpUniformlyDenseRealcompactImpliesRealcompact` in ZFC: the Tychonoff space
`OmegaOneIsolatedTop` has non-realcompact `C_p(X)` yet `C_p(X)` contains a uniformly dense
realcompact subspace. This formalizes the negative ZFC resolution originally established by
Aguilar-Velázquez, Rojas-Hernández, and Tkachuk (2023).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.CpOmegaOneIsolatedTopRealcompact

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2308

/-- Negative ZFC resolution of `TBE-OP-2308` (`CpUniformlyDenseRealcompactImpliesRealcompact`). -/
theorem not_cpUniformlyDenseRealcompactImpliesRealcompact :
    ¬ CpUniformlyDenseRealcompactImpliesRealcompact := by
  intro h
  obtain ⟨Y, hYdense, hYrc⟩ := exists_uniformlyDense_realcompact
  exact not_realcompactSpace_cpX (h OmegaOneIsolatedTop Y inferInstance hYdense hYrc)

end TopologyByExample.OpenProblems.Solutions.TbeOp2308
