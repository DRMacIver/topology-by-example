---
name: 'Strong fan tightness in preregular spaces of pointwise countable type'
kind: implication
hypotheses: [r1, pointwise-countable-type, countable-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.Alpha.CompactProducts.fan_type
---
## Statement

Every [$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
and [countable tightness](../properties/countable-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

At every point and for each open neighbourhood $U$, choose
[decreasing neighbourhoods](r1-pointwise-countable-type-clustering.md)
such that every diagonal selection clusters in $U$. Apply the
[selection criterion](clustering-selections-strong-fan.md).
$\blacksquare$
