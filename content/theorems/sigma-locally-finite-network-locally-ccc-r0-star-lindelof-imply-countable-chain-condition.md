---
name: 'The local chain condition in star-Lindelöf R₀ spaces with a network'
kind: implication
hypotheses: [sigma-locally-finite-network, locally-ccc, r0, star-lindelof]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.StarCover.StarLindelof.ccc_of_network_r0
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[star-Lindelöf](../properties/star-lindelof.md)
[R₀ space](../properties/r0.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The R₀ property ensures that each nonempty open set contains the
closure of any one of its points. The
[star selection criterion](star-selections-sigma-locally-finite-network-chain-condition.md)
now applies using the local countable chain condition. $\blacksquare$
