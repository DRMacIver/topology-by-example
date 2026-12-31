---
name: 'Coherence from unique sequential limits and a countable network locally'
kind: implication
hypotheses: [locally-countable-network, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.AlphaNetwork.coherent
---
## Statement

A space with [unique sequential limits](../properties/unique-sequential-limits.md)
that [locally has a countable network](../properties/locally-countable-network.md)
is [coherent](../properties/coherent.md).

## Proof

Each compact subspace inherits the local condition and is Lindelöf,
so it has a [countable network](locally-countable-network-lindelof-implies-countable-network.md).
It is therefore [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md)
and [sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).

The intersection of two compact subsets is
[sequentially compact](sequentially-compact-intersection-unique-limits.md)
by uniqueness of limits. As a subspace of the first compact set, it is
Lindelöf. Thus it is [compact](lindelof-countably-compact-implies-compact.md).
$\blacksquare$
