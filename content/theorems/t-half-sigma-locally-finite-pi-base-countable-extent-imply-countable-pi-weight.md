---
name: 'Countable extent makes a σ-locally finite $\pi$-base countable under $T_{1/2}$'
kind: implication
hypotheses: [t-half, sigma-locally-finite-pi-base, countable-extent]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.Cardinals.countablePiWeight_of_sigmaLocallyFinitePiBase
---
## Statement

A [$T_{1/2}$ space](../properties/t-half.md) with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and [countable extent](../properties/countable-extent.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

By the [extent bound for $\pi$-weight](t-half-sigma-locally-finite-pi-base-extent.md)
the $\pi$-weight is at most the extent, hence countable. $\blacksquare$
