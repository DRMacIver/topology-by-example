---
name: Local countable networks and finite discrete subspaces give local σ-compactness
kind: implication
hypotheses: [locally-countable-network, no-infinite-discrete-subspace]
conclusion: locally-sigma-compact
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.locallySigmaCompact_of_network
---
## Statement

A space that [locally has a countable network](../properties/locally-countable-network.md)
and has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Every point has a neighbourhood with a countable network. This
neighbourhood is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md)
and has no infinite discrete subspace. Thus it is
[σ-compact](hereditarily-lindelof-no-infinite-discrete-subspace-imply-sigma-compact.md).
$\blacksquare$
