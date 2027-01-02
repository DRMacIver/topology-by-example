---
name: 'Countable traces bound the size of families with common intervals for strict exceedances'
kind: general
concerns:
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.ExceedancePartitions.size_of_traces
---
## Statement

Assume the first clause of the
[Cohen trace hypothesis](../axioms/cohen-row-traces.md).
If $X\subseteq\mathbb N^{\mathbb N}$ consists of strictly
increasing functions and satisfies the
[countability and interval requirements](alpha-interval-partitions.md),
then $|X|\le\aleph_1$.

## Proof

By [$G_\delta$ separation in Baire space](alpha-interval-separation.md)
each countable $A\subseteq X$ is a relative $G_\delta$.
It is also a relative $F_\sigma$, since points are closed.
For disjoint countable $A,B\subseteq X$ the set $A$ itself
therefore separates $A$ from $B$ by a set of both kinds.
This makes $X$ a [weak $\lambda$-space](cohen-weak-lambda.md).

The cylinders determined by finite sequences of natural numbers
give a countable base for [Baire space](../spaces/baire-space/index.md).
Their restrictions to $X$ form a base there. The
[trace bound on second countable weak $\lambda$-spaces](cohen-weak-lambda.md)
gives the result. $\blacksquare$

The [comparison theorem](alpha-interval-models.md) puts this
bound alongside a large example under a different hypothesis
with the same values of the indicated cardinal characteristics.
