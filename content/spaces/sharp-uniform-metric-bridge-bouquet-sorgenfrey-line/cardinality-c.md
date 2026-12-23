---
value: independent
cases:
- axioms:
  - continuum-power-aleph-one
  value: true
  status: lean
  lean: TopologyByExample.MetricBridge.sharpUniform_cardinality_continuum
  lean_proof: "TopologyByExample.MetricBridge.sharpUniform_cardinality_continuum _ TopologyByExample.ConeBlowUpValues.real_le"
- axioms:
  - ~continuum-power-aleph-one
  value: false
  status: lean
  lean: TopologyByExample.MetricBridge.sharpUniform_not_cardinality_continuum
  lean_proof: "TopologyByExample.MetricBridge.sharpUniform_not_cardinality_continuum _ TopologyByExample.ConeBlowUpValues.real_le"
---
The space $B$ [has cardinality $\mathfrak c$](../sorgenfrey-line/cardinality-c.md). So the bouquet $X$ [has exactly $2^{\aleph_1}$ points](../../theorems/sharp-uniform-metric-bridge-bouquet-cardinality.md). This equals $\mathfrak c$ if and only if [$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
