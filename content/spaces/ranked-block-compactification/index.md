---
name: Compactification of the family with ranked labels
construction: base
lean:
  type: TopologyByExample.RankedBlocks.Space
  module: TopologyByExample.Spaces.RankedCompactification
forms:
  subject: the compactification of the family with ranked labels
---
## Definition

Partition a set $X$ of cardinality $\mathfrak c$ into levels $X_\alpha$
of cardinality $\mathfrak c$ indexed by $\alpha<\omega_1$. Call $\alpha$
the *rank* of each point in $X_\alpha$. Choose a maximal family of
countably infinite subsets of $X$ with pairwise finite intersections.
Call these subsets *blocks*. Every infinite subset of $X$ meets a block
infinitely, since otherwise a countably infinite subset could be added
to the family.

Assign to each block $A$ a distinct label $\ell(A)\in X$ of rank
strictly greater than all ranks in $A$. This is possible because the
ranks in $A$ are bounded in $\omega_1$ and there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ blocks.

Declare $U\subseteq X$ open if $A\setminus U$ is finite whenever
$\ell(A)\in U$. Take the [one-point compactification](../../operators/one-point-compactification.md)
$X\cup\{\infty\}$.

## Description

The rank restriction on the [injective labelling](../compact-injective-mad/index.md)
makes the compactification [scattered](scattered.md). Every
[compact subset is closed](kc-space.md). Yet $X$
[meets each compact Hausdorff subspace in a relatively closed set](k3-space.md) without being
closed in the compactification. Its adherence at $\infty$ can be
[witnessed by a countable subset](countable-tightness.md).
