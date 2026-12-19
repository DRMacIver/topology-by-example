---
value: true
status: lean
lean: TopologyByExample.RepeatedBouquet.Chart.double_torsion
lean_proof: |-
  by
    have := TopologyByExample.RepeatedBouquet.Uniform.preconnected 3
    exact TopologyByExample.RepeatedBouquet.Chart.double_torsion (TopologyByExample.RepeatedBouquet.Uniform.chart 3)
---
The two copies are the connected components, so the square of any
homeomorphism preserves each copy. Its restrictions to the copies
[have order dividing six](../metric-rigid-square-bouquet-three/torsion-homeomorphism-group.md).
The original homeomorphism thus has order dividing twelve. $\blacksquare$
