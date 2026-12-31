---
name: Basic disconnectedness for finitely many orbits of commuting periodic homeomorphisms
kind: implication
hypotheses: [lindelof, pseudocompact, abelian-homeomorphism-group, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.HomeoGroups.AbelianOrbit.periodic_basicallyDisconnected
---
## Statement

Suppose $X$ is [Lindelöf](../properties/lindelof.md) and
[pseudocompact](../properties/pseudocompact.md).
If its homeomorphisms [commute](../properties/abelian-homeomorphism-group.md),
have [finite order](../properties/torsion-homeomorphism-group.md) and
have [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [basically disconnected](../properties/basically-disconnected.md).

## Proof

The [components are open](abelian-finitely-many-orbits-open-components.md).
Each component $C$ is Lindelöf since it is closed, and pseudocompact
since it is a retract. Indeed, send its complement to any point of $C$.

Every homeomorphism of $C$ extends by the identity on its complement,
so such maps commute and have finite order. Two points of $C$ in the
same orbit in $X$ also lie in the same orbit in $C$, since a
homeomorphism sending one to the other preserves their component.
Thus $C$ has only finitely many orbits, and so is
[strongly connected](periodic-abelian-strongly-connected.md).

Every continuous real function on $X$ is therefore constant on each
component. Each cozero set and its complement are unions of open
components, so the cozero set is clopen. $\blacksquare$
