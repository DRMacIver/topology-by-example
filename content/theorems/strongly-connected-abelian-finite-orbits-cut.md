---
name: Fixed cut points in strongly connected spaces with finitely many orbits
kind: implication
hypotheses: [strongly-connected, abelian-homeomorphism-group, finitely-many-orbits, has-cut-point, ~has-isolated-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.OrbitIntervals.fixedPoint_of_stronglyConnected
---
## Statement

Suppose $X$ is [strongly connected](../properties/strongly-connected.md)
with [a cut point](../properties/has-cut-point.md) and
[no isolated points](../properties/has-isolated-point.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md), then $X$
has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

If a homeomorphism moved a cut point, a
[continuous real function would separate it from a translate](real-function-moving-cut-point.md).
Strong connectedness makes every such function constant. Hence every
homeomorphism fixes every cut point, and there is at least one.
$\blacksquare$
