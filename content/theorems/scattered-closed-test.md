---
name: "Testing scatteredness on closed subspaces"
kind: general
concerns: {properties: [scattered, has-isolated-point]}
status: lean
lean: TopologyByExample.scattered_of_isolated_in_closed
---
## Statement

A space is [scattered](../properties/scattered.md) if every
nonempty closed subspace has an [isolated point](../properties/has-isolated-point.md).

## Proof

Let $A$ be nonempty. An isolated point of $\overline A$ belongs
to $A$ by density, and remains isolated in $A$. $\blacksquare$
