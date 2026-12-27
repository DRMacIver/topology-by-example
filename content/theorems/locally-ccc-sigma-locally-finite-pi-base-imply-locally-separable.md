---
name: 'The local chain condition gives local separability with a σ-locally finite $\pi$-base'
kind: implication
hypotheses: [locally-ccc, sigma-locally-finite-pi-base]
conclusion: locally-separable
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.locallySeparable
---
## Statement

A [locally ccc](../properties/locally-ccc.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
is [locally separable](../properties/locally-separable.md).

## Proof

Every point has an [open neighbourhood with a countable $\pi$-base](locally-ccc-sigma-locally-finite-pi-base-open-neighbourhoods.md).
Choosing one point from each member of this $\pi$-base gives a countable dense
subset of that neighbourhood. $\blacksquare$
