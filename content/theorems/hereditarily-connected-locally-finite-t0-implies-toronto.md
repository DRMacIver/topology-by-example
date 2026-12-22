---
name: Locally finite hereditarily connected T₀ spaces are Toronto
kind: implication
hypotheses: [hereditarily-connected, t0, locally-finite]
conclusion: toronto
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.toronto_of_locallyFinite
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md),
[locally finite](../properties/locally-finite.md) [T₀](../properties/t0.md)
space is [Toronto](../properties/toronto.md).

## Proof

[Finite spaces are Toronto](finite-implies-toronto.md), so assume the space
is infinite. It is [scattered](locally-finite-t0-implies-scattered.md), and
therefore its open sets are the
[lower sets of a well-order](hereditarily-connected-scattered-well-order.md).
Every proper initial segment lies in a finite neighbourhood of the first
omitted point. Thus every proper initial segment is smaller than the space,
which is the [Toronto criterion](toronto-lower-sets-well-order.md).
$\blacksquare$
