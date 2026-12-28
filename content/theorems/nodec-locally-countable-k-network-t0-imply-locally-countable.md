---
name: Local countable $k$-networks in T₀ nodec spaces give countable neighbourhoods
kind: implication
hypotheses: [nodec, locally-countable-k-network, t0]
conclusion: locally-countable
status: lean
lean: TopologyByExample.NodecSpace.locallyCountable_of_kNetwork
---
## Statement

Every [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space that [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [locally countable](../properties/locally-countable.md).

## Proof

Each point has a neighbourhood with a countable $k$-network. This
subspace is $T_0$ and [nodec](subspace-nodec.md), so it is
[countable](nodec-countable-k-network-t0-imply-countable.md).
$\blacksquare$
