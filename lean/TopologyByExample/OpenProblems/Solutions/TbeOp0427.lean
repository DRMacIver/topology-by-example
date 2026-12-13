/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.UncountableJohnstone

/-!
# TBE-OP-0427

The construction and proof are in `TopologyByExample.Spaces.UncountableJohnstone`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0427

/-- **TBE-OP-0427** holds: there exists a dcpo whose Scott space is well-filtered yet not sober. -/
theorem proved : SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober :=
  ⟨UncountableJohnstone, UncountableJohnstone.instPartialOrder, UncountableJohnstone.scottTopology,
    UncountableJohnstone.isDCPO, UncountableJohnstone.isScottTopology_scottTopology,
    UncountableJohnstone.isWellFilteredSpace, UncountableJohnstone.not_isSoberSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0427
