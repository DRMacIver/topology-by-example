---
name: Infinite T₀ Toronto spaces failing T₁ are rigid
kind: implication
hypotheses: [t0, toronto, ~t1, ~finite]
conclusion: rigid
status: lean
lean: TopologyByExample.TorontoOrder.rigid
---
## Statement

Every infinite [T₀](../properties/t0.md)
[Toronto space](../properties/toronto.md) failing [T₁](../properties/t1.md)
is [rigid](../properties/rigid.md).

## Proof

The [order classification](toronto-order-classification.md) gives a
well-order which is the specialisation order or its reverse. Every
homeomorphism preserves this well-order. A strictly increasing
self-map of a well-order cannot move a point downwards. Applying
this to the homeomorphism and its inverse shows that every point is
fixed. $\blacksquare$
