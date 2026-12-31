---
name: 'Automatic continuity from neighbourhood covers'
kind: general
concerns:
  properties: [regular, cech-complete, countably-pracompact, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.ClusterCovers.topological
---
## Statement

Let $G$ be a group with a [regular](../properties/regular.md) topology
and separately continuous multiplication. Assume it has a dense set
and neighbourhood covers satisfying the
[cluster point hypothesis](cluster-covers-and-neighbourhood-assignments.md).
Then $G$ is a topological group.

## Proof

The [density test](cluster-covers-and-neighbourhood-assignments.md)
gives the required relation on an open square for each neighbourhood
assignment. The [open product argument](cluster-covers-and-open-products.md)
gives a product inside every nonempty open set. Apply the
[continuity criterion](regular-semitopological-continuity.md).
$\blacksquare$
