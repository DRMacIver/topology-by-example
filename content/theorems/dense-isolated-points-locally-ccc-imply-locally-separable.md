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

Take the interior $U$ of a neighbourhood with the countable chain
condition. The open singletons in $U$ are pairwise disjoint open sets
in the original neighbourhood, so there are only countably many.
Their union is dense in $U$ because $U$ is open in the ambient space.
$\blacksquare$
