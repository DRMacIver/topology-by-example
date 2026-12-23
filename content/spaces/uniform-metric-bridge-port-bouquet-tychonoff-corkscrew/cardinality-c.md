---
value: independent
cases:
- axioms:
  - continuum-power-aleph-one
  value: true
  status: lean
  lean: TopologyByExample.LiphamUniformPort.cardinality_continuum
  lean_proof: "TopologyByExample.LiphamUniformPort.cardinality_continuum _ (TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.TychonoffCorkscrew.cardinality)"
- axioms:
  - ~continuum-power-aleph-one
  value: false
  status: lean
  lean: TopologyByExample.LiphamUniformPort.not_cardinality_continuum
  lean_proof: "TopologyByExample.LiphamUniformPort.not_cardinality_continuum _ (TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.TychonoffCorkscrew.cardinality)"
---
The space $B$ [has cardinality $\aleph_1$](../tychonoff-corkscrew/results/cardinality.md). So the bouquet $X$ [has exactly $2^{\aleph_1}$ points](../../theorems/uniform-metric-bridge-bouquet-cardinality.md). This equals $\mathfrak c$ if and only if [$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
