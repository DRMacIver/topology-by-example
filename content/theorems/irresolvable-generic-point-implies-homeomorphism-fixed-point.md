---
name: Every homeomorphism of an irresolvable space fixes its generic point
kind: implication
hypotheses: [has-generic-point, ~resolvable]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HasGenericPoint.fixedPoint_of_irresolvable
---
## Statement

Every [irresolvable](../properties/resolvable.md) space with a
[generic point](../properties/has-generic-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be a generic point and $h$ a homeomorphism of the space onto
itself. The singleton $\{p\}$ is dense, so its image $\{h(p)\}$ is dense
as well. Irresolvability forces these two singletons to meet, giving
$h(p)=p$. $\blacksquare$
