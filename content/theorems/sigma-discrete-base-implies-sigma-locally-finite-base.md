---
name: 'Discrete families are locally finite'
kind: implication
hypotheses: [sigma-discrete-base]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.SigmaDiscreteBase.sigmaLocallyFinite
---
## Statement

A [σ-discrete base](../properties/sigma-discrete-base.md) is
[σ-locally finite](../properties/sigma-locally-finite-base.md).

## Proof

For each discrete family a point has a neighbourhood meeting at
most one member, and thus only finitely many. $\blacksquare$
