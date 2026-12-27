---
name: 'Countable pseudocharacter of the added point'
kind: general
concerns:
  operators: [one-point-lindelof-extension]
  properties: [gdelta-points, countable]
status: lean
lean: TopologyByExample.LindelofExtension.countable_of_top_gδ
---
## Statement

If the new point of the [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is a [$G_\delta$ point](../properties/gdelta-points.md), then $X$ is
[countable](../properties/countable.md).

## Proof

Write $\{\infty\}$ as a countable intersection of open sets. Their complements
are countable and cover $X$. $\blacksquare$
