---
name: Metrizability passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.metrizable, arg1.metrizable]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.metrizableSpace_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[metrizable](../properties/metrizable.md), then $X$ is metrizable.

## Proof

The inner copy $i[X]$ is a subspace of $D(X)$ homeomorphic to $X$, and every subspace of a
metrizable space is metrizable. $\blacksquare$
