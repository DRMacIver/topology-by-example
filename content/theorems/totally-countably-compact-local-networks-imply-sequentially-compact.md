---
name: Sequential compactness from total countable compactness and local countable networks
kind: implication
hypotheses: [totally-countably-compact, locally-countable-network]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.seqCompact_of_local_network
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
space that [locally has a countable network](../properties/locally-countable-network.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Each sequence has a subsequence contained in a compact set $K$.
The subspace $K$ [inherits the local condition](subspace-locally-countable-network.md)
and is Lindelöf, so it [has a countable network](locally-countable-network-lindelof-implies-countable-network.md).
It is therefore [sequentially compact](countable-network-countably-compact-imply-sequentially-compact.md).
A further subsequence converges in $K$. $\blacksquare$
