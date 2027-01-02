---
name: 'Countable metacompactness from a σ-locally finite network and compact point closures in finite dimension'
kind: implication
hypotheses: [compact-point-closures, sigma-locally-finite-network, finite-dimensional]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_iff_compact_point_closures
lean_proof: >-
  TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_iff_compact_point_closures.mpr h1
---
## Statement

A [finite-dimensional](../properties/finite-dimensional.md) space with
[compact point closures](../properties/compact-point-closures.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Apply the sufficiency direction of the
[point closure criterion in finite dimension](finite-dimension-network-countable-metacompactness.md). $\blacksquare$
