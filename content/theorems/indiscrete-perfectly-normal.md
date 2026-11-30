---
name: Indiscrete spaces are perfectly normal
kind: implication
hypotheses: [indiscrete]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.IndiscreteTopology.perfectlyNormalSpace
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

Let $X$ be indiscrete. The closed sets of $X$ are $\emptyset$ and $X$. Both are
open, so both are $G_\delta$ sets. Of two disjoint closed sets one is empty, so
$\emptyset$ and $X$ are disjoint open sets containing them. $\blacksquare$
