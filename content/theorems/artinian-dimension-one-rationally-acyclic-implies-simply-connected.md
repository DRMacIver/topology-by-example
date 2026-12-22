---
name: Rationally acyclic Artinian spaces of dimension at most one are simply connected
kind: implication
hypotheses: [artinian, dim-at-most-one, rationally-acyclic]
conclusion: simply-connected
status: lean
lean: TopologyByExample.ArtinianSpace.simplyConnected_of_rationallyAcyclic
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md)
[Artinian](../properties/artinian.md) space of
[dimension at most one](../properties/dim-at-most-one.md) is
[simply connected](../properties/simply-connected.md).

## Proof

Every fundamental group $G$ is
[free](artinian-dimension-one-free-fundamental-groups.md). Sending
the elements of a free basis to the corresponding letters of $F(G)$
gives a section of the free group projection $F(G)\to G$. Thus $G$
admits [partial lifts](order-two-partial-lifts.md). Since it is also
[finitely generated](artinian-implies-finitely-generated-fundamental-group.md),
the [simple connectivity criterion](partial-lifts-rationally-acyclic-simply-connected.md)
applies. $\blacksquare$
