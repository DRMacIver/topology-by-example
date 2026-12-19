/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Katowice

/-!
# Axiom Ω and nontrivial autohomeomorphisms

The original conditional proof was formalised by Antigravity (Google's AI model).
This reduction to the Katowice theorem was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0980

/-- TBE-OP-0980 follows from the impossibility of its hypothesis. -/
public theorem proved :
    BetaNatAndUltrafilters.AxiomOmegaImpliesNontrivialAutohomeoBetaNatRemainder :=
  fun h ↦ (Katowice.not_axiomOmega h).elim

end TopologyByExample.OpenProblems.Solutions.TbeOp0980
