---
name: "From semilocal simple connectivity to local contractibility"
kind: implication
hypotheses: [metrizable, separable, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.localContractible_of_semiSimple
---
## Statement

A locally path connected separable metrizable space of dimension at most
one that is [semilocally simply connected](../properties/semilocally-simply-connected.md)
is [locally contractible](../properties/locally-contractible.md).

## Proof

As in the [local simple connectivity argument](dimension-one-semilocal-to-local-simple.md),
there is a basis of path connected open sets containing no circle.
Each is separable, metrizable and locally path connected, so
[contraction along unique arcs](no-circle-contraction.md) applies. $\blacksquare$
