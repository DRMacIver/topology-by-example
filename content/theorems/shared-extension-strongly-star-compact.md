---
name: 'Strong star-compactness of a shared extension'
kind: transfer
operator: shared-extension
conditions: [arg1.nonempty]
clauses:
  - [result.strongly-star-compact]
status: lean
lean: TopologyByExample.SharedExtension.stronglyStarCompact
---
## Statement

For every nonempty $X$ the [shared extension](../operators/shared-extension.md)
$H(X)$ is [strongly star-compact](../properties/strongly-star-compact.md).

## Proof

The single hub $h_0$ has full star in every open cover.
Indeed, each cover member through an original point $x$ contains its
private leaf and every hub. Since there is at least one original point,
these members cover the whole extension. $\blacksquare$
