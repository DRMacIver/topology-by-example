---
name: 'Pseudoradial hereditarily Lindelöf spaces with countable fan tightness and compact closed irreducible subspaces are $k_1$-spaces'
kind: general
concerns: {properties: [pseudoradial, hereditarily-lindelof, countable-fan-tightness, compact, k1-space]}
status: lean
lean: TopologyByExample.FanTightness.compact_test
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If every closed [irreducible](../glossary/irreducible-closed-set.md) subspace of $X$ is
[compact](../properties/compact.md), then $X$ is a
[$k_1$-space](../properties/k1-space.md).

## Proof

Suppose $A\cap K$ is closed in $K$ for each compact $K\subseteq X$.
A convergent sequence together with its limit forms a compact set,
so $A$ is sequentially closed. If $x\in\overline A\setminus A$,
choose an [irreducible subset](irreducible-fan-subsets.md) $B\subseteq A$
with $x\in\overline B$. The closure $K=\overline B$ is again
irreducible, hence compact. Then $A\cap K$ is closed in $K$ and
contains its dense subset $B$, contradicting $x\notin A$. $\blacksquare$
