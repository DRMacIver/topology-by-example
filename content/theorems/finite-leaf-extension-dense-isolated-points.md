---
name: 'Isolated points are dense in the private sequence extension'
kind: transfer
operator: finite-leaf-extension
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.FiniteLeafExtension.denseIsolated
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ has a
[dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

The leaves are isolated. An open neighbourhood of an original point
$x$ contains all but finitely many points of the row over $x$, so
every nonempty open set meets the set of leaves. $\blacksquare$
