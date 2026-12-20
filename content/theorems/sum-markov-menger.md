---
name: A disjoint sum is Markov Menger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: markov-menger
axioms: []
status: lean
lean: TopologyByExample.SumMenger.markov_menger_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[Markov Menger](../properties/markov-menger.md) if and only if
both summands are Markov Menger.

## Proof

*From the summands to the sum.*
Fix a representative in the original cover for each trace on either
summand, as a function of the cover and the trace. Give the current
traces and the current turn number to the two strategies. Take the
representatives of all the selected traces. This gives a finite response
using only the permitted information. Each summand is covered because
its own strategy wins.

*From the sum to the summands.*
Enlarge each member of a cover of $X$ by all of $Y$.
Restrict the response on the sum to $X$. This still uses only the turn
number and the current cover. Interchange $X$ and $Y$ for the other
summand. $\blacksquare$
