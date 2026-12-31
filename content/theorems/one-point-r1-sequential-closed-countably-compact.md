---
name: 'Closed countably compact subsets of an $R_1$ space with sequential one-point compactification are compact'
kind: general
concerns:
  properties: [r1, sequential, countably-compact, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.compact_closed_of_sequential
---
## Statement

If $X$ is [$R_1$](../properties/r1.md) and its
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [sequential](../properties/sequential.md), then every closed
[countably compact](../properties/countably-compact.md) subset of $X$
is [compact](../properties/compact.md).

## Proof

Let $F$ be such a set. The open copy of $X$ is
[sequential](one-point-compactification-sequential-reflection.md),
and sequentiality passes to closed subspaces. Hence $F$ is
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).

If $F$ were noncompact it would fail to be closed in $X^*$.
Sequentiality gives a sequence in $F$ tending to a point outside
$F$. This point must be $\infty$. Take a subsequence converging
also to some point of $F$. Its range together with this limit is compact in $X$. By the $R_1$
property, every point of the closure is indistinguishable from a point of the set,
so this closure is compact as well. The complement of this closure is a
neighbourhood of $\infty$ missing the entire subsequence, a
contradiction. $\blacksquare$
