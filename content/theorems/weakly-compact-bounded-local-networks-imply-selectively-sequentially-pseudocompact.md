---
name: Convergent selections using local countable networks
kind: implication
hypotheses: [weakly-compact-bounded, locally-countable-network]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.of_local_network
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
space that [locally has a countable network](../properties/locally-countable-network.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Each compact subspace [inherits the local condition](subspace-locally-countable-network.md).
Being Lindelöf, it [has a countable network](locally-countable-network-lindelof-implies-countable-network.md)
and is therefore [sequentially compact](countable-network-countably-compact-imply-sequentially-compact.md).
Apply the [selection criterion](weakly-compact-bounded-sequentially-compact-witnesses.md).
$\blacksquare$
