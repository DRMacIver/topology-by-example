---
name: Countable k-networks after marking
kind: general
concerns:
  properties: [countable-k-network, metrizable, compact]
status: lean
lean: TopologyByExample.MarkedCoarsening.countableKNetwork
---
## Statement

Let $X$ be metrizable with a [countable $k$-network](../properties/countable-k-network.md).
For $A\subseteq X$, keep precisely the open sets which miss $A$ or have
countable complement. The resulting space has a countable $k$-network.

## Proof

The [compact subsets are unchanged](marked-coarsening-compact-subsets.md).
For any such compact set inside a retained open set, an old $k$-network
supplies a finite cover of the compact set inside that open set. So the
same countable family works. $\blacksquare$
