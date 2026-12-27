---
name: 'A σ-locally finite base gives a σ-locally finite $\pi$-base'
kind: implication
hypotheses: [sigma-locally-finite-base]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_base
---
## Statement

A space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Remove the empty set from each locally finite family. For every
nonempty open set, a base element about any one of its points lies
inside it and survives this removal. $\blacksquare$
