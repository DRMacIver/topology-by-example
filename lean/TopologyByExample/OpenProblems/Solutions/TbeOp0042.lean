/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC

/-!
# Morita's conjecture M(b)

Problem TBE-OP-0042 asks whether a normal `T₁` space `X` must be metrizable when `X × Y` is
normal for every normal `T₁` space `Y` whose product with every metrizable space is normal. The
answer is yes, in ZFC. The argument of K. Chiba, T. C. Przymusiński and M. E. Rudin (Topology
Appl. 22 (1986), Proposition 1 and Lemma 3) reduces a positive answer to the existence, for every
uncountable cardinal `κ`, of a normal space whose products with all metrizable spaces are normal
and which has an increasing open `ω₁`-cover with no refinement by at most `κ` closed sets;
Z. Balogh (Topology Appl. 115 (2001), Theorem 1) constructed such spaces.

The proof is assembled in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`, which
describes which parts follow the two papers and which are our own arguments.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0042.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0042

/-- **Chiba–Przymusiński–Rudin and Balogh.** A normal `T₁` space whose product with every normal
`T₁` space having normal products with all metrizable spaces is normal, is metrizable. -/
theorem proved : SetTheoreticFlagship.MoritaConjectureB :=
  Morita.moritaConjectureB

end TopologyByExample.OpenProblems.Solutions.TbeOp0042
