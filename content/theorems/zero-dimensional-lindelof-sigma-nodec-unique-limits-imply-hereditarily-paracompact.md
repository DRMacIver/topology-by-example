---
name: Zero-dimensional nodec Lindelöf Σ-spaces with unique sequential limits are hereditarily paracompact
kind: implication
hypotheses: [unique-sequential-limits, zero-dimensional, nodec, lindelof-sigma]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.NodecSpace.hereditary_of_lindelofSigma
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md)
[nodec](../properties/nodec.md) [Lindelöf Σ-space](../properties/lindelof-sigma.md)
with [unique sequential limits](../properties/unique-sequential-limits.md)
is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

There are [only countably many non-isolated points](lindelof-sigma-nodec-countable-derivative.md).
Hence [every subspace is ultraparacompact](countable-derivative-ultraparacompact-subspaces.md):
each open cover has a refinement by disjoint open sets. A disjoint open
cover is locally finite. $\blacksquare$
