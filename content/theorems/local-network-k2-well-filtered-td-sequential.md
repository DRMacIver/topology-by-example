---
name: 'Sequentiality of well-filtered $T_D$ $k_2$-spaces locally having a countable network'
kind: implication
hypotheses: [locally-countable-network, k2-space, well-filtered, t-d]
conclusion: sequential
status: lean
lean: TopologyByExample.AlphaNetwork.sequential_td
---
## Statement

A [well-filtered](../properties/well-filtered.md)
[$T_D$](../properties/t-d.md) [$k_2$-space](../properties/k2-space.md)
that [locally has a countable network](../properties/locally-countable-network.md)
is [sequential](../properties/sequential.md).

## Proof

Each compact subspace inherits the local condition and is Lindelöf,
so it has a [countable network](locally-countable-network-lindelof-implies-countable-network.md)
and is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
Thus every sequentially closed set has
[compact intersection with each compact subspace](compact-subspaces-hereditarily-lindelof-tests.md).
This is sufficient in the
[well-filtered $T_D$ closedness argument](compact-tests-well-filtered-td.md).
$\blacksquare$
