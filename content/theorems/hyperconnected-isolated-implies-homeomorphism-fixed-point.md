---
name: Every homeomorphism of a hyperconnected space fixes its isolated point
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HasIsolatedPoint.fixedPoint_of_hyperconnected
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space with an
[isolated point](../properties/has-isolated-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be isolated and $h$ a homeomorphism of the space onto itself.
The nonempty open sets $\{p\}$ and $\{h(p)\}$ must meet, so $h(p)=p$. $\blacksquare$
