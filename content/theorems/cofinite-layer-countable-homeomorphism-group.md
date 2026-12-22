---
name: 'Uncountably many homeomorphisms of a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.countable-homeomorphism-group]
status: lean
lean: TopologyByExample.CofiniteLayer.not_countableHomeomorphismGroup
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$
has [uncountably many autohomeomorphisms](../properties/countable-homeomorphism-group.md).

## Proof

Identify the added layer with $\mathbb R$. For each $a\in\mathbb R$,
translate the layer by $a$ and fix $X$ pointwise. The map and its inverse
are [continuous](cofinite-layer-maps.md). Distinct translations are
distinguished by the image of $0$. $\blacksquare$
