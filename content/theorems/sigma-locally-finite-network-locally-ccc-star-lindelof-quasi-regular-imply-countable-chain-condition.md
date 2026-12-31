---
name: 'The local chain condition in quasi-regular star-Lindelöf spaces with a network'
kind: implication
hypotheses: [sigma-locally-finite-network, locally-ccc, star-lindelof, quasi-regular]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.StarCover.StarLindelof.ccc_of_network_quasiRegular
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[star-Lindelöf](../properties/star-lindelof.md)
[quasi-regular](../properties/quasi-regular.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Each nonempty open set contains the closure of some nonempty
open set, and hence the closure of any point of that smaller set.
Apply the [star selection criterion](star-selections-sigma-locally-finite-network-chain-condition.md)
using the local countable chain condition. $\blacksquare$
