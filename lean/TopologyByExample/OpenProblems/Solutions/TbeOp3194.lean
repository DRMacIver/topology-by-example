/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2761

/-!
# TBE-OP-3194: a submetacompact `C_p(X)` need not be Lindelöf for compact `X`

Problem TBE-OP-3194 (V. V. Tkachuk, *A `C_p`-Theory Problem Book. Special Features of Function
Spaces*, 2014, Open Problem 4.5.21, compact case) asks: if `X` is compact Hausdorff and `C_p(X)`
is submetacompact, must `C_p(X)` be Lindelöf? The question is taken from the catalogue's
statement.

The answer is no: the witness `[0, ω₁]` of TBE-OP-2761 is compact Hausdorff.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3194

/-- A compact Hausdorff space whose submetacompact function space is not Lindelöf. -/
theorem disproved : ¬ CompactCpSubmetacompactImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance inferInstance
    inferInstance TbeOp2761.isSubmetacompact_cpSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp3194
