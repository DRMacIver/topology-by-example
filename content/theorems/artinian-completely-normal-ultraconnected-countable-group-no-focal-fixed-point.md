---
name: Fixed points in completely normal ultraconnected Artinian spaces without focal points
kind: implication
hypotheses: [artinian, completely-normal, ultraconnected, countable-homeomorphism-group, ~empty-space-property, ~has-focal-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_no_focal
---
## Statement

Let $X$ be a [nonempty](../properties/empty-space-property.md)
[completely normal](../properties/completely-normal.md)
[ultraconnected](../properties/ultraconnected.md)
[Artinian space](../properties/artinian.md) with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md).
If $X$ has [no focal point](../properties/has-focal-point.md), then it has
the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Starting with any $x \in X$, choose
[$y \in \overline{\{x\}}$](artinian-completely-normal-ultraconnected-invariant-classes.md)
such that each point of $C=\overline{\{y\}}$ is indistinguishable
from its image under every homeomorphism.

If $C$ were finite, every nonempty closed set would meet $C$ by
ultraconnectedness. In fact any finitely many nonempty closed sets
would have a common point in $C$, by induction. Since $C$ is finite,
some point of $C$ would then belong to every nonempty closed set,
contrary to the absence of a focal point.

Thus $C$ is infinite, whereas
[only finitely many points have indistinguishable partners](countable-homeomorphism-group-finite-inseparable-points.md).
Any point in $C$ with no such partner is fixed by every homeomorphism.
$\blacksquare$
