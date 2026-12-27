---
name: 'Strong star-Lindelöfness of a shared extension'
kind: transfer
operator: shared-extension
clauses:
  - [result.strongly-star-lindelof]
status: lean
lean: TopologyByExample.SharedExtension.stronglyStarLindelof
---
## Statement

For every $X$ the [shared extension](../operators/shared-extension.md)
$H(X)$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

The countable set of hubs has full star in every open cover. It
already contains all hubs, and each cover member through an original
point $x$ contains the leaf of $x$ and meets this set. $\blacksquare$
