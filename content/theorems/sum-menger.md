---
name: A disjoint sum is Menger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: menger
axioms: []
status: lean
lean: TopologyByExample.SumMenger.menger_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[Menger](../properties/menger.md) if and only if
both summands are Menger.

## Proof

*From the summands to the sum.*
Given a sequence of covers of the sum, take its traces on each summand.
On each side choose finitely many traces at each turn so that all the
chosen traces together cover that summand. For each trace chosen at
turn $n$, select a member of the $n$th cover inducing it. The union of
the two finite selections at each turn witnesses the Menger property.

*From the sum to the summands.*
Extend every member of a cover of $X$ by all of $Y$. Apply
the Menger property to the extended covers and restrict the selections
to $X$. The same argument applies to $Y$. $\blacksquare$
