---
name: Full normality passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.fully-normal, arg1.fully-normal]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.fullyNormalSpace_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[fully normal](../properties/fully-normal.md), then $X$ is fully normal.

## Proof

If $D(X)$ is fully normal, then it is both [fully T₄](../properties/fully-t4.md) and
[T₁](../properties/t1.md). Both properties pass to $X$, by
[full T₄ passing to the space](alexandroff-duplicate-fully-t4.md) and
[T₁ passing to the space](alexandroff-duplicate-t1.md), so $X$ is fully normal.
$\blacksquare$
