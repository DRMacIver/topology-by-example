/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.Orthocompactness
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof

/-!
# TBE-OP-3203: an orthocompact `C_p(X)` need not be Lindelöf

Problem TBE-OP-3203 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function
Spaces*, 2011, Open Problem 4.5.9) asks: if `C_p(X)` is orthocompact for a Tychonoff space `X`,
must `C_p(X)` be Lindelöf? The question is taken from the catalogue's statement.

The answer is no. A point-finite open family is interior-preserving: a nonempty intersection of
members of it involves only finitely many of them. So a metacompact space is orthocompact
(`TopologyByExample.orthocompact_of_metacompactSpace`), and
`C_p([0, ω₁])` is metacompact (`TopologyByExample.CpOrdinal.metacompact_cp`) but not Lindelöf
(`TopologyByExample.CpOrdinal.not_lindelofSpace_cpSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3203

/-- An orthocompact function space need not be Lindelöf: `X = [0, ω₁]`. -/
theorem disproved : ¬ CpOrthocompactImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance
    (@orthocompact_of_metacompactSpace _ _ CpOrdinal.metacompact_cp))

end TopologyByExample.OpenProblems.Solutions.TbeOp3203
