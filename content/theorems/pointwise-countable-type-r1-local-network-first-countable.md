---
name: 'First countability in $R_1$ spaces of pointwise countable type locally having a countable network'
kind: implication
hypotheses: [r1, locally-countable-network, pointwise-countable-type]
conclusion: first-countable
status: lean
lean: TopologyByExample.AlphaNetwork.first_local
---
## Statement

An [$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
that [locally has a countable network](../properties/locally-countable-network.md)
is [first countable](../properties/first-countable.md).

## Proof

Each compact subspace inherits the local condition and is Lindelöf.
It therefore has a [countable network](locally-countable-network-lindelof-implies-countable-network.md)
and is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
Apply the [compact subspace test](pointwise-countable-type-compact-subspaces-lindelof.md).
$\blacksquare$
