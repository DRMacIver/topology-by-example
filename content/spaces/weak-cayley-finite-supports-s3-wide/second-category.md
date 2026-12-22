---
value: true
status: lean
lean: TopologyByExample.Cayley.not_isMeagre
lean_proof: >-
  TopologyByExample.Cayley.not_isMeagre
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 0 ℝ true
---
Fix an edge and let $W$ be the set of its points other than the
two ends. The set $W$ is disjoint from all other edges, so it is open in the weak
topology. The inclusion of the edge is a continuous injection of the
[compact](../rigid-square/compact.md) space $K$ into the [Hausdorff](t2.md) network,
hence an embedding. So $W$ is homeomorphic to $K$ without two points, which is a
nonempty locally compact Hausdorff space.
The space $W$ is regular and locally compact, so it is
[a Baire space](../../theorems/regular-weakly-locally-compact-implies-baire.md), and
[nonempty Baire spaces are of second category](../../theorems/baire-nonempty-implies-second-category.md).

If $A$ is nowhere dense in the network, then $A\cap W$ is nowhere dense in $W$, because
$W$ is open. So the network is not a countable union of nowhere dense sets.
$\blacksquare$
