---
name: 'Countable metacompactness from a σ-locally finite network and compact point closures in σ-discrete spaces'
kind: implication
hypotheses: [compact-point-closures, sigma-locally-finite-network, sigma-discrete]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countablyMetacompact_iff
lean_proof: >-
  TopologyByExample.SigmaDiscreteSpace.countablyMetacompact_iff.mpr h1
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space with
[compact point closures](../properties/compact-point-closures.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Apply the sufficiency direction of the
[point closure criterion for σ-discrete spaces](sigma-discrete-network-countable-metacompactness-criterion.md). $\blacksquare$
