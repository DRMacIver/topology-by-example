---
value: true
status: lean
lean: TopologyByExample.CHBouquet.BaloghCube.hasCountableDispersionSet
lean_proof: TopologyByExample.CHBouquet.BaloghCube.hasCountableDispersionSet required_pos_ch
---
## Proof

Balogh's Dowker space is [scattered](../balogh-dowker/scattered.md) and [Hausdorff](../balogh-dowker/t2.md), and [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md). The Cantor cube is totally disconnected, because distinct points differ in some coordinate and the projection to that coordinate is a continuous map to a discrete space. Since [a disjoint sum is totally disconnected if both summands are](../../theorems/sum-totally-disconnected.md), $D$ is totally disconnected. [Metric port bouquets over totally disconnected spaces have countable dispersion sets](../../theorems/metric-port-bouquet-dispersion.md). $\blacksquare$
