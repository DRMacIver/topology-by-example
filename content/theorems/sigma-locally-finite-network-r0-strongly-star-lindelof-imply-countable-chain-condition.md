---
name: 'The chain condition for strongly star-Lindelöf R₀ spaces with a network'
kind: implication
hypotheses: [sigma-locally-finite-network, r0, strongly-star-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.ccc_of_network_r0
---
## Statement

Every [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
[R₀ space](../properties/r0.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

In an R₀ space an open set contains the closure of each of its points.
Hence the [star selection criterion](star-selections-sigma-locally-finite-network-chain-condition.md)
applies with a countable selection of points. $\blacksquare$
