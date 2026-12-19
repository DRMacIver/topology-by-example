---
name: Compactness for connected domains and totally disconnected targets
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.connected, ~arg2.totally-disconnected, ~arg2.compact, result.compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.compact_of_preconnected
---
## Statement

For a [connected](../properties/connected.md) domain $X$ and a
[compact](../properties/compact.md)
[totally disconnected](../properties/totally-disconnected.md) target $Y$,
the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is compact.

## Proof

If $X$ is nonempty, [evaluation](pointwise-function-space-connected-constant.md)
at a point is a homeomorphism to $Y$. If $X$ is empty, the function
space is a singleton. Both cases give compactness. $\blacksquare$
