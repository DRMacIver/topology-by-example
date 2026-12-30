---
name: Covering the points of countable multiplicity
kind: general
concerns: {properties: [countable-extent, t1]}
status: lean
lean: TopologyByExample.ChartShrinking.select_low
references:
- {source: aull-1973-aquaro, locator: "Theorem 1 and its proof, pp. 106–107"}
---
## Statement

In a [T₁](../properties/t1.md) space of
[countable extent](../properties/countable-extent.md), every open cover
$\mathcal U$ has a countable subfamily covering every point that
belongs to at most countably many members of $\mathcal U$.

## Proof

Otherwise choose such points $x_\alpha$, $\alpha<\omega_1$, successively.
At stage $\alpha$ choose $x_\alpha$ outside every cover member containing
an earlier point. This is possible since only countably many points
and hence only countably many cover members have been used so far.

The points are distinct, and every member of the cover contains at most
one of them. Thus every point has a neighbourhood meeting the set in at
most one point. If that point differs from the centre of the neighbourhood,
remove it using the T₁ property. The resulting uncountable set has no
accumulation point, contradicting countable extent. $\blacksquare$
