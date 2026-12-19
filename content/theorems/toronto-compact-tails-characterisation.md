---
name: Compactness selects the topology of tails
kind: characterisation
hypotheses: [toronto, countable, t0, compact, ~t1, ~finite]
spaces: [right-order-naturals]
status: lean
lean: TopologyByExample.TorontoSpace.tails
---
## Statement

A compact countably infinite [T₀](../properties/t0.md)
[Toronto space](../properties/toronto.md) failing [T₁](../properties/t1.md)
is homeomorphic to the natural numbers with the
[topology of tails](../spaces/right-order-naturals/index.md).

## Proof

Of the [two right order topologies](countable-toronto-order-rays.md), the
topology of initial segments is not compact. The open sets
$\{0,\ldots,n\}$ cover $\mathbb N$ and no finite subfamily suffices. $\blacksquare$
