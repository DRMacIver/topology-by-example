---
name: 'An infinite-order homeomorphism of a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.CofiniteLayer.not_torsionHomeomorphismGroup
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$
admits a [homeomorphism of infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

Translate the added real layer by $1$ and fix $X$ pointwise. Both this
map and its inverse are [continuous](cofinite-layer-maps.md).
The $n$th iterate sends the added point $0$ to $n$, so no positive
iterate is the identity. $\blacksquare$
