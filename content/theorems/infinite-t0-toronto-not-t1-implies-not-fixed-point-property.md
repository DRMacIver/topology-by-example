---
name: A fixed-point-free map on an infinite T₀ Toronto space failing T₁
kind: implication
hypotheses: [t0, toronto, ~t1, ~finite]
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.TorontoOrder.not_fixedPointProperty
---
## Statement

No infinite [T₀](../properties/t0.md) [Toronto space](../properties/toronto.md)
failing [T₁](../properties/t1.md) has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

By the [order classification](toronto-order-classification.md), the space
is an infinite initial ordinal with the upper set or lower set topology.
It has no greatest element, so the successor map $\alpha\mapsto\alpha+1$
is a fixed-point-free self-map. It is increasing, hence the inverse
image of any upper set is an upper set and the inverse image of any
lower set is a lower set. Thus it is continuous in either topology.
$\blacksquare$
