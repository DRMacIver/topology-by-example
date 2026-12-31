---
name: Local separability from dense isolated points and the local chain condition
kind: implication
hypotheses: [dense-isolated-points, locally-ccc]
conclusion: locally-separable
status: lean
lean: TopologyByExample.DenseIsolatedPoints.locallySeparable
---
## Statement

A [locally ccc](../properties/locally-ccc.md) space with
[dense isolated points](../properties/dense-isolated-points.md)
is [locally separable](../properties/locally-separable.md).

## Proof

Fix $x$ and let $U$ be the interior of a neighbourhood of $x$ satisfying
the countable chain condition. The open singletons in $U$ are pairwise
disjoint open sets in that neighbourhood, so there are only countably
many. Every nonempty open subset of $U$ is open in the ambient space and
therefore contains one of them. Thus their union is a countable dense
subset of the neighbourhood $U$ of $x$. $\blacksquare$
