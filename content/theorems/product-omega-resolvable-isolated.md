---
name: "Detecting ω-resolvability by an isolated point in the other factor"
kind: transfer
operator: product
clauses:
  - [~result.omega-resolvable, ~arg2.has-isolated-point, arg1.omega-resolvable]
exchange: true
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_prod
---
## Statement

If the [product](../operators/product.md) $X\times Y$
is [ω-resolvable](../properties/omega-resolvable.md) and $Y$ has an
[isolated point](../properties/has-isolated-point.md), then $X$
is ω-resolvable. The same holds with the factors interchanged.

## Proof

For an isolated point $y\in Y$ the map $x\mapsto(x,y)$ is open.
Apply the [open map theorem](open-map-omega-resolvable-preimage.md). $\blacksquare$
