---
name: Local countable $k$-networks in nodec spaces give σ-compact neighbourhoods
kind: implication
hypotheses: [nodec, locally-countable-k-network]
conclusion: locally-sigma-compact
status: lean
lean: TopologyByExample.NodecSpace.locallySigmaCompact_of_kNetwork
---
## Statement

Every [nodec](../properties/nodec.md) space that
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Each point has a neighbourhood with a countable $k$-network. This
subspace is [nodec](subspace-nodec.md), so it is
[σ-compact](nodec-countable-k-network-imply-sigma-compact.md).
$\blacksquare$
