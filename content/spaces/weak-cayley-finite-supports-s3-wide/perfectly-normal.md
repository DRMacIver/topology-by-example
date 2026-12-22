---
value: true
status: lean
lean: TopologyByExample.Cayley.weak_perfectlyNormal
lean_proof: >-
  TopologyByExample.Cayley.weak_perfectlyNormal
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 0 ℝ
---
Each edge has two different ends, and each vertex is an end of infinitely
many edges because $J$ is infinite. So the map from the disjoint sum
of the edges onto the network is
[a closed continuous surjection](../../theorems/weak-square-network-gluing.md).
The sum is metrizable, since every edge is a copy of the
[metrizable](../rigid-square/metrizable.md) rigid square $K$, and
[metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md).
[Closed continuous images of perfectly normal spaces are perfectly normal](../../theorems/closed-image-perfectly-normal.md).
$\blacksquare$
