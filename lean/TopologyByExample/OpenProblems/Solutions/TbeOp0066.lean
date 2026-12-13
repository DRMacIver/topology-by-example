/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC

/-!
# Morita's conjecture M(c)

Problem TBE-OP-0066 asks whether a normal `T₁` space `X` must be metrizable and a countable union
of closed locally compact subspaces when `X × Y` is normal for every normal `T₁` countably
paracompact space `Y`. The answer is yes, in ZFC. Here it is derived from Morita's conjecture
M(b) (TBE-OP-0042, proved following K. Chiba, T. C. Przymusiński and M. E. Rudin (Topology Appl.
22 (1986)) and Z. Balogh (Topology Appl. 115 (2001))) through the implication M(b) ⇒ M(c)
formalized in `TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`. That implication is
due to Morita; its formalization is our own reconstruction (see that file).

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0066.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0066

/-- **Morita's conjecture M(c).** A normal `T₁` space whose product with every normal `T₁`
countably paracompact space is normal is metrizable and a countable union of closed locally
compact subspaces. -/
theorem proved : SetTheoreticFlagship.MoritaConjectureC :=
  Morita.moritaConjectureC

end TopologyByExample.OpenProblems.Solutions.TbeOp0066
