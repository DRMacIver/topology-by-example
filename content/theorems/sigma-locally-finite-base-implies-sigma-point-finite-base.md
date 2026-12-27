---
name: 'Local finiteness gives point finiteness in each family'
kind: implication
hypotheses: [sigma-locally-finite-base]
conclusion: sigma-point-finite-base
status: lean
lean: TopologyByExample.HasSigmaPointFiniteBase.of_sigmaLocallyFinite
---
## Statement

A [σ-locally finite base](../properties/sigma-locally-finite-base.md)
is [σ-point-finite](../properties/sigma-point-finite-base.md).

## Proof

In a locally finite family, the members containing a given point
are among the finitely many meeting a suitable neighbourhood of
that point. $\blacksquare$
