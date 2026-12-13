---
name: Full T₄ passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.fully-t4, arg1.fully-t4]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.fullyT4Space_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[fully T₄](../properties/fully-t4.md), then $X$ is fully T₄.

## Proof

The inner copy $i[X]$ is a closed subspace of $D(X)$ homeomorphic to $X$. Since
[full T₄ passes to closed subspaces](closed-subspace-fully-t4.md), $X$ is fully T₄.
$\blacksquare$
