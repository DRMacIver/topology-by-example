---
value: true
status: lean
lean: TopologyByExample.Cayley.weak_frechetUrysohn
lean_proof: >-
  TopologyByExample.Cayley.weak_frechetUrysohn
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 1 ℕ
---
Each edge has two different ends, and each vertex is an end of infinitely
many edges because $J$ is infinite. So the map from the disjoint sum
of the edges onto the network is
[a closed continuous surjection](../../theorems/weak-square-network-gluing.md).
The sum is metrizable, since every edge is a copy of the
[metrizable](../rigid-square/metrizable.md) rigid square $K$. It is therefore
[first countable](../../theorems/metrizable-implies-first-countable.md), and
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md).
[Closed continuous images of Fréchet–Urysohn spaces are Fréchet–Urysohn](../../theorems/closed-image-frechet-urysohn.md).
$\blacksquare$
