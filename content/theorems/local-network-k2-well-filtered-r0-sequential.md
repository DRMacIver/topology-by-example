---
name: 'Sequentiality of well-filtered $R_0$ $k_2$-spaces locally having a countable network'
kind: implication
hypotheses: [locally-countable-network, k2-space, well-filtered, r0]
conclusion: sequential
status: lean
lean: TopologyByExample.AlphaNetwork.sequential_r0
---
## Statement

A [well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) [$k_2$-space](../properties/k2-space.md)
that [locally has a countable network](../properties/locally-countable-network.md)
is [sequential](../properties/sequential.md).

## Proof

Each compact subspace inherits the local condition and is Lindelöf,
so it has a [countable network](locally-countable-network-lindelof-implies-countable-network.md)
and is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
For any sequentially closed set $A$, this gives
[compactness of $A\cap K$ for every compact $K$](compact-subspaces-hereditarily-lindelof-tests.md).
The [well-filtered $R_0$ test](compact-tests-well-filtered-r0.md)
makes $A$ closed. $\blacksquare$
