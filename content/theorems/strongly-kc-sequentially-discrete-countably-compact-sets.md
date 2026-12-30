---
name: Countably compact subsets of sequentially discrete strongly KC spaces are finite
kind: general
concerns: {properties: [strongly-kc, sequentially-discrete, countably-compact]}
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.finite_of_isCountablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) subset of a
[strongly KC](../properties/strongly-kc.md),
[sequentially discrete](../properties/sequentially-discrete.md) space
is [finite](../properties/finite.md).

## Proof

Let $A$ be countably compact. For each $x\in A$ the set
$A\setminus\{x\}$ is [still countably compact](sequentially-discrete-countably-compact-deletion.md),
so it is closed by the strongly KC property. Its complement isolates
$x$ in $A$. Thus $A$ is discrete, and an infinite discrete space
cannot be countably compact. $\blacksquare$
