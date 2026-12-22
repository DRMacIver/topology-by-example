---
value: false
status: lean
lean: TopologyByExample.RepeatedBouquet.Chart.double_infinitelyManyOrbits
lean_proof: |-
  by
    have := TopologyByExample.RepeatedBouquet.Compact.preconnected 3
    exact TopologyByExample.RepeatedBouquet.Chart.double_infinitelyManyOrbits (TopologyByExample.RepeatedBouquet.Compact.chart 3)
---
Each homeomorphism maps each connected component onto one of the two
copies of the bouquet. In the coordinates of the copies each restriction
is a homeomorphism of the bouquet, hence
[preserves height](../compact-rigid-square-bouquet-three/torsion-homeomorphism-group.md).
Different heights give different orbits. $\blacksquare$
