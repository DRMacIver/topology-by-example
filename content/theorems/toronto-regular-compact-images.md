---
name: Uncountable compact images in Toronto spaces of regular cardinality
kind: general
concerns: {properties: [toronto, has-isolated-point, t1, compact, countable-k-network]}
status: lean
lean: TopologyByExample.TorontoSpace.compact_image_of_gap
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) [Toronto space](../properties/toronto.md)
without [isolated points](../properties/has-isolated-point.md), of
infinite regular cardinality $\kappa$. Suppose $2^\mu<2^\kappa$
for all cardinals $\mu<\kappa$.

If $Y$ is [compact](../properties/compact.md) with a
[countable k-network](../properties/countable-k-network.md) and
$p:Y\to X$ is continuous with uncountable image, then $p(Y)$ is dense,
contains a sequence tending to every point of $X$, and has no
countable k-network.

## Proof

Give $X$ a [well-order with closed initial segments in proper closed sets](toronto-closed-initial-segments.md).
The [compact image theorem](closed-initial-segments-compact-images.md)
applies to this order. $\blacksquare$
