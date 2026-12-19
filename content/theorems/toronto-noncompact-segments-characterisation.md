---
name: Noncompactness selects the topology of initial segments
kind: characterisation
hypotheses: [toronto, countable, t0, ~t1, ~compact]
spaces: [right-order-reverse-naturals]
status: lean
lean: TopologyByExample.TorontoSpace.segments
---
## Statement

A noncompact countable [T₀](../properties/t0.md)
[Toronto space](../properties/toronto.md) failing [T₁](../properties/t1.md)
is homeomorphic to the natural numbers with the
[topology of initial segments](../spaces/right-order-reverse-naturals/index.md).

## Proof

Noncompactness implies infinitude. Of the
[two right order topologies](countable-toronto-order-rays.md), the topology
of tails is compact, since any open set containing $0$ is the whole space. $\blacksquare$
