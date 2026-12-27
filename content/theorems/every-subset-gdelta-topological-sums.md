---
name: "Topological sums of Q-spaces"
kind: general
concerns: {properties: [every-subset-gdelta]}
status: lean
lean: TopologyByExample.EverySubsetGDelta.sigma
---
## Statement

An arbitrary topological sum of [Q-spaces](../properties/every-subset-gdelta.md)
is a Q-space.

## Proof

For each subset $A$ of the sum, write its trace in summand
$i$ as the intersection of a sequence $(U_{in})_n$ of open sets
in that summand. For each $n$ take the union of $U_{in}$ over
the summands. This is open and the intersection over $n$ is $A$,
as one sees by taking traces. $\blacksquare$
