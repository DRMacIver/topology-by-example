---
name: Complete metrizability passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.completely-metrizable, arg1.completely-metrizable]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.isCompletelyMetrizableSpace_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[completely metrizable](../properties/completely-metrizable.md), then $X$ is completely
metrizable.

## Proof

Every outer singleton is open, so the inner copy $i[X]$ is a closed subspace of $D(X)$
homeomorphic to $X$. A closed subspace of a completely metrizable space is completely
metrizable, so $X$ is completely metrizable. $\blacksquare$
