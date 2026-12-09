/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Squarefree
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# TBE-OP-1153: finite powers minimal does not imply all powers minimal

D. L. Grant asked (Problem L2 of *Problems from Topology Proceedings*, ed. E. Pearl, 2003) whether
a group all of whose finite powers are minimal must have all its powers minimal. The answer is
no: D. L. Grant and W. W. Comfort, *Products and cardinal invariants of minimal topological
groups*, Canad. Math. Bull. 29 (1986), 44–49, Theorem 4.1 (p. 47, read): for the subgroup `G_r` of
the torsion of the circle of elements whose order is divisible by no `r`-th power of a prime,
every finite power `G_r^m` (`0 ≤ m < ω`) is minimal while `G_r^ω` is not.

We take `r = 2`: `SqfGroup`, the elements of squarefree order with the subspace topology, written
multiplicatively. All finite powers are minimal (`isMinimalGroup_fin_pi`) and the countable power
is not (`not_isMinimalGroup_nat_pi`). The proofs, in `Squarefree`, `Criterion` and `Circle`,
differ from the paper's (a prime-order argument for the finite powers, a solenoid-type closed
subgroup for the countable power) and were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. The paper's proof of (a)
uses a criterion of R. M. Stephenson (1971, not read) as quoted there. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open TopologyByExample.OpenProblems

/-- Grant's power problem has a negative answer: the squarefree-order torsion of the circle has
all finite powers minimal but its countable power is not minimal (Grant and Comfort 1986). -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlL02AllFinitePowersMinimalImpliesAnyPower :=
  fun h => not_isMinimalGroup_nat_pi (h SqfGroup isMinimalGroup_fin_pi ℕ)

end TopologyByExample.OpenProblems.Solutions.TbeOp1153
