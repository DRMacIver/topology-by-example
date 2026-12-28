---
name: 'Isolated points are dense in the shared extension'
kind: transfer
operator: shared-extension
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.SharedExtension.denseIsolated
---
## Statement

The [shared extension](../operators/shared-extension.md) $H(X)$ has a
[dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

Every leaf and every shared point is isolated. An open set containing
an original point $x$ contains its leaf $l_x$, so every nonempty open
set contains an added point. $\blacksquare$
