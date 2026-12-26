---
name: 'Isolated points are dense in the private extension'
kind: transfer
operator: private-extension
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.PrivateExtension.denseIsolated
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ has a
[dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

Every leaf is isolated. An open set containing an original point
$x$ contains both its leaves $x_0,x_1$, so the leaves meet every
nonempty open set. $\blacksquare$
