---
name: Local countable networks give local σ-compactness under submetacompactness and core-compactness
kind: implication
hypotheses: [core-compact, submetacompact, locally-countable-network]
conclusion: locally-sigma-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.locallySigmaCompact_of_submeta_localNetwork
---
## Statement

A [core-compact](../properties/core-compact.md)
[submetacompact](../properties/submetacompact.md) space with a
[countable network locally](../properties/locally-countable-network.md)
is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Take a neighbourhood $A$ of the given point with a countable network.
Then $A$ is
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md)
and hence has [countable spread](hereditarily-lindelof-implies-countable-spread.md).
It is therefore
[contained in a σ-compact set](submetacompact-core-compact-countable-spread-subset.md),
which is itself a neighbourhood of the point. $\blacksquare$
