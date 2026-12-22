---
value: independent
cases:
- axioms:
  - continuum-power-aleph-one
  value: true
  status: lean
  lean: TopologyByExample.MetricBridge.sharpUniform_cardinality_continuum
  lean_proof: "TopologyByExample.MetricBridge.sharpUniform_cardinality_continuum _ TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_cardinality_c.le"
- axioms:
  - ~continuum-power-aleph-one
  value: false
  status: lean
  lean: TopologyByExample.MetricBridge.sharpUniform_not_cardinality_continuum
  lean_proof: "TopologyByExample.MetricBridge.sharpUniform_not_cardinality_continuum _ TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_cardinality_c.le"
---
The space $B$ [has cardinality $\mathfrak c$](../deleted-rational-bernstein-niemytzki-corkscrew/cardinality-c.md). So the bouquet $X$ [has exactly $2^{\aleph_1}$ points](../../theorems/sharp-uniform-metric-bridge-bouquet-cardinality.md). This equals $\mathfrak c$ if and only if [$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
