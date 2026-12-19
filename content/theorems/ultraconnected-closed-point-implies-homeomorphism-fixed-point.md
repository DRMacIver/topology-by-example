---
name: Every homeomorphism of an ultraconnected space fixes its closed point
kind: implication
hypotheses: [ultraconnected, has-closed-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HasClosedPoint.fixedPoint_of_ultraconnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space with a
[closed point](../properties/has-closed-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be closed and $h$ a homeomorphism of the space onto itself.
The nonempty closed sets $\{p\}$ and $\{h(p)\}$ must meet, so $h(p)=p$. $\blacksquare$
