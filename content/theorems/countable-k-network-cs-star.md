---
name: 'Countable $k$-networks give countable $cs^*$-character'
kind: general
concerns:
  properties: [countable-k-network, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.CountableKNetwork.csStar
---
## Statement

Every space with a [countable $k$-network](../properties/countable-k-network.md)
has [countable $cs^*$-character](transversal-network-tests.md).

## Proof

Let $S$ be an infinite set converging to $x$, and $U$ an open
neighbourhood of $x$. The set $K=\{x\}\cup(S\cap U)$ is compact.
In any open cover the member covering $x$ leaves only finitely many
points uncovered. Finitely many members of the $k$-network contained
in $U$ cover $K$. Since $S\cap U$ is infinite, at least one of them
meets $S$ infinitely. Thus the same network works at every point. $\blacksquare$

The [converse holds for countable spaces](transversal-countable-networks.md).
