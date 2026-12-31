---
name: 'Compact neighbourhood closures in pseudonormal core-compact spaces with a torsion homeomorphism group and finitely many orbits'
kind: implication
hypotheses: [pseudonormal, core-compact, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.pseudo_orbits
---
## Statement

Let $X$ be a space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ is [pseudonormal](../properties/pseudonormal.md)
and [core-compact](../properties/core-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Choose a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
of each point. Its closure consists of topologically indistinguishable
points. Such a class is finite, since on an infinite class one could
shift a copy of the integers and fix every other point, obtaining a
homeomorphism of infinite order.
Thus every singleton closure contains a countable closed class of
indistinguishable points. The [shrinking argument](countable-closed-classes-pseudonormal-core-compact.md)
applies. $\blacksquare$
