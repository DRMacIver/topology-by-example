---
name: Fixed points with a countable group and no focal point
kind: implication
hypotheses: [artinian, ultraconnected, coherent, countably-compact,
  countable-homeomorphism-group, ~empty-space-property, ~has-focal-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_countable_no_focal
---
## Statement

Let $X$ be a nonempty [ultraconnected](../properties/ultraconnected.md)
[countably compact](../properties/countably-compact.md)
[coherent](../properties/coherent.md) [Artinian](../properties/artinian.md)
space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
and no [focal point](../properties/has-focal-point.md).
Then $X$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Write $x\le y$ if $y\in\overline{\{x\}}$. The set of points with a
distinct indistinguishable partner is
[finite](countable-homeomorphism-group-finite-inseparable-points.md).
By ultraconnectedness choose $z$ above this set and any given starting
point. Since $z$ is not focal, some $t$ is not below $z$.

Take a common upper bound of $t$ and $z$ and then a point $y$ above
it whose [indistinguishability class is invariant](artinian-ultraconnected-coherent-invariant-classes.md).
If $y$ had a distinct indistinguishable partner, we would have
$t\le y\le z$. Thus its class is a singleton, so every homeomorphism
fixes $y$. $\blacksquare$
