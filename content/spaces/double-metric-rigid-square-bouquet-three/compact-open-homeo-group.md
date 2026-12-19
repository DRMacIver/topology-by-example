---
value: true
status: lean
lean: TopologyByExample.RepeatedBouquet.Chart.double_compactOpen
lean_proof: |-
  by
    have := TopologyByExample.RepeatedBouquet.Uniform.preconnected 3
    have := TopologyByExample.RepeatedBouquet.Uniform.metrizable 3
    exact TopologyByExample.RepeatedBouquet.Chart.double_compactOpen (TopologyByExample.RepeatedBouquet.Uniform.chart 3)
---
Use the [compact invariant sets of the bouquet](../metric-rigid-square-bouquet-three/compact-open-homeo-group.md).
For a compact set $C$ in the sum, take the union of its traces in the
two copies, viewed in a single bouquet. This is compact, so lies in a
compact invariant set $L$ of that bouquet. The two copies of $L$ together
form a compact invariant set containing $C$, since a homeomorphism
permutes the components. The same compact-open tests as for a single
bouquet now give continuity of composition and inversion. $\blacksquare$
