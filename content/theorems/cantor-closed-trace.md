---
name: Closed traces on Cantor copies
kind: general
concerns: {properties: [contains-cantor-set]}
status: lean
lean: TopologyByExample.ContainsCantorSet.of_closed_trace
---
## Statement

Let $X$ be a subspace of $Y$, and let $C\subseteq Y$ be a
[Cantor set](../properties/contains-cantor-set.md). If $C\cap X$ is uncountable and closed in $C$, then $X$ contains
a Cantor set.

## Proof

The intersection is an uncountable compact metrizable space, so
[contains a Cantor set](uncountable-compact-metrizable-cantor.md). $\blacksquare$
