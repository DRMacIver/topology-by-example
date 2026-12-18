---
name: 'Connected door spaces failing T₁ are Alexandrov'
kind: implication
hypotheses: [door, connected, ~t1]
conclusion: alexandrov
status: lean
lean: TopologyByExample.DoorSpace.connected_alexandrov
---
## Statement

Every connected [door space](../properties/door.md) failing [$T_1$](../properties/t1.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

The space is nondiscrete. If there is only one nonisolated point $p$,
every set omitting $p$ is open. An open set containing $p$ is therefore
clopen, hence the whole space. This gives the excluded point topology.

Otherwise the [principal ultrafilter description](door-principal-presentation.md)
gives an isolated point $p$ such that every set containing $p$ is open.
Every open set missing $p$ is then clopen, hence empty. This gives the
particular point topology.

In both cases arbitrary intersections of open sets are open. $\blacksquare$
