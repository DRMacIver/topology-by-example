---
name: First countable R₀ almost P-spaces have partition topologies
kind: implication
hypotheses: [r0, almost-p-space, first-countable]
conclusion: partition-topology
status: lean
lean: TopologyByExample.AlmostPSpace.partition_of_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md)
[$R_0$](../properties/r0.md)
[almost P-space](../properties/almost-p-space.md) has a
[partition topology](../properties/partition-topology.md).

## Proof

For each $x$ the intersection of its open neighbourhoods has
[nonempty interior](almost-p-space-first-countable-saturations.md).
By $R_0$ this intersection consists precisely of the points with
the same open neighbourhoods as $x$. Its interior contains at least
one of these points, so contains all of them. Thus the classes
of indistinguishable points are open and every open set is a union
of classes. $\blacksquare$
