---
name: Local countability in σ-discrete spaces with local countable networks
kind: implication
hypotheses: [sigma-discrete, locally-countable-network]
conclusion: locally-countable
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.locallyCountable
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space that
[locally has a countable network](../properties/locally-countable-network.md)
is [locally countable](../properties/locally-countable.md).

## Proof

At each point take a neighbourhood with a countable network.
It is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md),
so it has [countable spread](hereditarily-lindelof-implies-countable-spread.md).
Intersecting the discrete layers with the neighbourhood gives a cover by
countably many discrete subspaces. The neighbourhood is therefore
[countable](sigma-discrete-countable-spread-imply-countable.md). $\blacksquare$
