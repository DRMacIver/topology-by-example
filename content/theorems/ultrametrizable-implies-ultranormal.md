---
name: Ultrametrizable spaces are ultranormal
kind: implication
hypotheses: [ultrametrizable]
conclusion: ultranormal
status: lean
lean: TopologyByExample.ultranormal_of_ultrametrizable
---
## Statement

Ultrametrizable spaces are ultranormal.

## Proof

For disjoint closed sets $A,B$, let $U$ be the union of all open
balls centred in $A$ and missing $B$. It is open, contains $A$ and
misses $B$.

At any point outside $U$, choose an open ball missing $A$. If this
ball met one of the balls in the union, the two would be nested,
since in an ultrametric any point of a ball serves as its centre by
the strong triangle inequality. Neither inclusion is possible, since
each ball misses the centre of the other. Thus the complement of $U$
is open. $\blacksquare$
