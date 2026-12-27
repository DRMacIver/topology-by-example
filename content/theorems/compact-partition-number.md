---
name: Bounds on the compact partition number
kind: general
concerns: {properties: [compact], spaces: [baire-space]}
status: lean
lean: TopologyByExample.CardinalCharacteristics.compactPartitionNumber_bounds
---
## Statement

Write $\kappa$ for the least cardinality of a partition of
[Baire space](../spaces/baire-space/index.md) $\mathbb N^{\mathbb N}$
into [compact](../properties/compact.md) sets. This **compact partition
number** satisfies
$$
\mathfrak d\le\kappa\le\mathfrak c,
$$
where $\mathfrak d$ is the
[dominating number](bounding-dominating-splitting-numbers.md)
and $\mathfrak c$ is the cardinality of the continuum.

## Proof

For each nonempty compact set $A\subseteq\mathbb N^{\mathbb N}$ put
$$
g_A(n)=\max\{f(n):f\in A\}.
$$
The maximum exists because each coordinate projection has a finite
image on $A$. Given any compact cover, every function is bounded
pointwise by $g_A$ for some nonempty member $A$ of the cover.
These bounds thus form a dominating family. This gives the lower
bound even for covers. For the upper bound partition Baire space
into singletons. $\blacksquare$
