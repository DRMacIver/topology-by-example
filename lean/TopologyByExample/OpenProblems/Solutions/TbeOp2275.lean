/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.CoveringBridges
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof

/-!
# TBE-OP-2275: a meta-Lindelöf `C_p(X)` need not be Lindelöf

Problem TBE-OP-2275 (V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions Answers Gen.
Topology 35 (2017); also *A `C_p`-Theory Problem Book*, Vol. 2) asks: if `C_p(X)` is meta-Lindelöf
for a Tychonoff space `X`, must `C_p(X)` be Lindelöf? The question is taken from the catalogue's
statement.

The answer is no. A point-finite open refinement is point-countable, so a metacompact space is
meta-Lindelöf (`TopologyByExample.meta_of_metacompact`), and `C_p([0, ω₁])` is metacompact
(`TopologyByExample.CpOrdinal.metacompact_cp`) but not Lindelöf
(`TopologyByExample.CpOrdinal.not_lindelofSpace_cpSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2275

/-- A meta-Lindelöf function space need not be Lindelöf: `X = [0, ω₁]`. -/
theorem disproved : ¬ CpMetaLindelofImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance
    (isMetaLindelof_iff_metaLindelofSpace.2
      (@meta_of_metacompact _ _ CpOrdinal.metacompact_cp)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2275
