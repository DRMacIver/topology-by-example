---
name: Meagre sets in Baire almost P-spaces
kind: general
concerns: {properties: [baire, almost-p-space]}
status: lean
lean: TopologyByExample.AlmostPSpace.nowhereDense_of_meagre
---
## Statement

In a [Baire](../properties/baire.md)
[almost P-space](../properties/almost-p-space.md) every meagre
set is nowhere dense.

## Proof

If $A$ is meagre, its complement contains a countable intersection
$G$ of dense open sets. By the Baire property $G$ is dense.
Every nonempty open set meets $G$ in a nonempty $G_\delta$ set,
which has nonempty interior. Thus the interior of the complement
of $A$ is dense. $\blacksquare$
