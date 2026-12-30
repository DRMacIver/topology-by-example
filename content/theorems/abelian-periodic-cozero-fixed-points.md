---
name: Strong connectedness from fixed points of commuting periodic homeomorphisms
kind: implication
hypotheses: [lindelof, pseudocompact, connected, abelian-homeomorphism-group, torsion-homeomorphism-group, finitely-many-orbits, homeomorphism-fixed-point-property]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.HomeoGroups.AbelianOrbit.stronglyConnected
---
## Statement

Let $X$ be [connected](../properties/connected.md),
[Lindelöf](../properties/lindelof.md) and
[pseudocompact](../properties/pseudocompact.md). Suppose its homeomorphisms
[commute](../properties/abelian-homeomorphism-group.md), have
[finite order](../properties/torsion-homeomorphism-group.md) and have
[finitely many orbits](../properties/finitely-many-orbits.md).
If [every homeomorphism has a fixed point](../properties/homeomorphism-fixed-point-property.md),
then $X$ is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f:X\to\mathbb R$ be continuous. A homeomorphism $g$ fixes each
point in the orbit of any of its fixed points, by commutativity.
So $f\circ g-f$ vanishes on a whole orbit. Since
[every orbit meets every nonempty cozero set](abelian-periodic-cozero-orbits.md),
the difference vanishes everywhere.

Thus $f$ is constant on each orbit. For any $y\in X$, apply the
same cozero set argument to $f-f(y)$ and the orbit of $y$. It
follows that $f$ is constant on $X$. $\blacksquare$
