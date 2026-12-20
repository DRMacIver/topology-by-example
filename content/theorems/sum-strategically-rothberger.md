---
name: A disjoint sum is strategically Rothberger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: strategically-rothberger
axioms: []
status: lean
lean: TopologyByExample.SumMenger.strategically_rothberger_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[strategically Rothberger](../properties/strategically-rothberger.md) if and only if
both summands are strategically Rothberger.

## Proof

*From the summands to the sum.*
Play the strategy on $X$ on even turns and the strategy on $Y$ on odd
turns. Give each strategy the traces of the covers on its own turns,
in their original order. Respond with a member of the current cover
having the chosen trace, fixing the rule for choosing representatives
in advance. Each simulated history is available at the turn where it
is needed. The even and odd answers cover $X$ and $Y$ respectively.

*From the sum to the summands.*
Extend every member of each cover of $X$ by $Y$.
Trace the winning response on the sum back to $X$. This gives a strategy
on $X$ depending only on the history, and interchanging the summands
gives one on $Y$. $\blacksquare$
