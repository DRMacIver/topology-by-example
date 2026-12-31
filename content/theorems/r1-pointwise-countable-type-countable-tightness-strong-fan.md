---
name: 'Countably tight $R_1$ spaces of pointwise countable type have countable strong fan tightness'
kind: implication
hypotheses: [countable-tightness, r1, pointwise-countable-type]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.Alpha.CompactProducts.fan_type
---
## Statement

Every [countably tight](../properties/countable-tightness.md)
[$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

At every point and for each open neighbourhood $U$, choose
[decreasing neighbourhoods](r1-pointwise-countable-type-clustering.md)
such that every diagonal selection clusters in $U$. Apply the
[selection criterion](clustering-selections-strong-fan.md).
$\blacksquare$
