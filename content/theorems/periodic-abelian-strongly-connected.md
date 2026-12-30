---
name: Strong connectedness for finitely many orbits of commuting periodic homeomorphisms
kind: implication
hypotheses: [lindelof, pseudocompact, abelian-homeomorphism-group, torsion-homeomorphism-group, finitely-many-orbits, connected]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.HomeoGroups.AbelianOrbit.periodic_stronglyConnected
---
## Statement

Suppose $X$ is [connected](../properties/connected.md),
[Lindelöf](../properties/lindelof.md) and
[pseudocompact](../properties/pseudocompact.md).
If its homeomorphisms [commute](../properties/abelian-homeomorphism-group.md),
have [finite order](../properties/torsion-homeomorphism-group.md) and
have [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [strongly connected](../properties/strongly-connected.md).

## Proof

Suppose $f\colon X\to\mathbb R$ is continuous and nonconstant. Its
translates under the homeomorphism group $G$ give a
[compact connected Hausdorff factor](periodic-abelian-compact-factor.md)
with at least two points. On this factor $G$ acts with finitely many
orbits, each dense. As $G$ is abelian and torsion, the factor has
[at most one point](periodic-abelian-dense-orbits.md), a contradiction.
$\blacksquare$
