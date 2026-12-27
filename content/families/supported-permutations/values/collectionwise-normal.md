---
property: collectionwise-normal
value: true
when: [supported, contains]
status: lean
lean: TopologyByExample.PointwisePerm.Data.restricted_collectionwise
lean_proof: 'TopologyByExample.PointwisePerm.Data.restricted_collectionwise d h_supported h_contains'
---
Take a discrete family of closed sets. In each cylinder meeting
at least two members choose points in two distinct members.
Use these points in the [successive partitions](../results/scheduled-cells.md),
taking arbitrary points of the cylinder for any other choices.

On each branch through a point some cell meets at most one member.
Otherwise both sequences converge to the same point, and a
neighbourhood of that point meeting at most one member eventually
contains both choices, a contradiction. Taking the first such
cells gives an open partition. For each member, the union of the
cells meeting it gives an open neighbourhood, and these
neighbourhoods are pairwise disjoint. $\blacksquare$
