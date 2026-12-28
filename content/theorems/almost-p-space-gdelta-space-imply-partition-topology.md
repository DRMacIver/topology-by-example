---
name: 'Almost P-spaces with all closed sets $G_\delta$ have a partition topology'
kind: implication
hypotheses: [almost-p-space, gdelta-space]
conclusion: partition-topology
status: lean
lean: TopologyByExample.AlmostPSpace.partition_of_gdelta
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) that is a
[$G_\delta$ space](../properties/gdelta-space.md) has a
[partition topology](../properties/partition-topology.md).

## Proof

Every [$G_\delta$ space is $R_0$](gdelta-space-implies-r0.md),
so the closures of singletons are the classes of topologically
indistinguishable points. Each class is a nonempty $G_\delta$,
hence has nonempty interior. An open set meeting a class contains
all of it, so each class is open. $\blacksquare$
