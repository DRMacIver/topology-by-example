---
name: Weakly Lindelöf weakly locally compact spaces with a σ-locally finite network are separable
kind: implication
hypotheses: [weakly-lindelof, weakly-locally-compact, sigma-locally-finite-network]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_weaklyLindelof_weaklyLocallyCompact_network
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space
with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [separable](../properties/separable.md).

## Proof

For each point choose a compact neighbourhood $K$. The network restricts
to a σ-locally finite network on $K$, which is Lindelöf by compactness.
Hence $K$ has a [countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md)
and is [separable](countable-network-implies-hereditarily-separable.md).

The interiors of the chosen neighbourhoods cover the space. Select
countably many with dense union. For each selected interior take a
countable dense subset of the corresponding compact neighbourhood.
Their union is countable and its closure contains all the selected interiors,
so it is dense. $\blacksquare$
