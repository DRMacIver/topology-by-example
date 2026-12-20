---
name: A disjoint sum is 2-Markov Menger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: 2-markov-menger
axioms: []
status: lean
lean: TopologyByExample.SumMenger.two_markov_menger_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[2-Markov Menger](../properties/2-markov-menger.md) if and only if
both summands are 2-Markov Menger.

## Proof

*From the summands to the sum.*
Play the two strategies simultaneously, giving each the traces of the
covers on its own summand. For each selected trace choose an original
member inducing it, by a choice fixed for the current cover and trace.
The union of the two finite answers covers both summands over the
course of the play. At turn $n$ the two strategies use only $n$, the
current cover and, when $n>0$, the preceding cover.

*From the sum to the summands.*
Extend each cover of $X$ by adjoining $Y$ to each member.
Feed the resulting covers to the strategy on the sum and restrict each
answer to $X$. Extending the last two covers requires no earlier
information. The same argument applies to $Y$. $\blacksquare$
