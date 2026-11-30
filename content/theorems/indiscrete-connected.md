---
name: Indiscrete spaces are connected
kind: implication
hypotheses: [indiscrete]
conclusion: connected
status: lean
lean: TopologyByExample.IndiscreteTopology.preconnectedSpace
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[connected](../properties/connected.md).

## Proof

Let $X$ be indiscrete, and suppose that $X = U \cup V$ with $U$ and $V$ disjoint
nonempty open sets. The only nonempty open set is $X$, so $U = V = X$, and then
$U \cap V = X$ is nonempty, contradicting disjointness. $\blacksquare$
