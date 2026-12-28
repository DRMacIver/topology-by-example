---
name: P-spaces with σ-locally finite π-bases are locally separable
kind: implication
hypotheses: [p-space, sigma-locally-finite-pi-base]
conclusion: locally-separable
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.locallySeparable_of_pSpace
---
## Statement

A [P-space](../properties/p-space.md) with a
[σ-locally finite π-base](../properties/sigma-locally-finite-pi-base.md)
is [locally separable](../properties/locally-separable.md).

## Proof

Every point has an
[open neighbourhood with a countable π-base](p-space-sigma-locally-finite-pi-base-open-neighbourhoods.md).
Each such neighbourhood is [separable](countable-pi-weight-implies-separable.md). $\blacksquare$
