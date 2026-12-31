---
name: 'Strong star-Lindelöfness of $T_0$ spaces of countable extent under a torsion homeomorphism group with finitely many orbits'
kind: implication
hypotheses: [torsion-homeomorphism-group, finitely-many-orbits, t0, countable-extent]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.OnePointTests.strong_star_orbits_t0
---
## Statement

Suppose $X$ is [$T_0$](../properties/t0.md), has
[countable extent](../properties/countable-extent.md) and its
homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md).
Then $X$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

The [descent through the orbits](torsion-finite-orbits-compact-specialisation.md)
gives a point $p$ in every singleton closure such that all points of
$\overline{\{p\}}$ are indistinguishable from $p$. By $T_0$ this makes
$p$ a closed point. Apply the
[closed point test for countable stars](countable-extent-closed-points-strong-star.md).
$\blacksquare$
