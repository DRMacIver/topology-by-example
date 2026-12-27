---
name: 'One locally finite family suffices'
kind: implication
hypotheses: [locally-finite-base]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.sigmaLocallyFinite
---
## Statement

A [locally finite base](../properties/locally-finite-base.md)
is [σ-locally finite](../properties/sigma-locally-finite-base.md).

## Proof

Take the base itself as the first family and use empty families
thereafter. $\blacksquare$
