---
name: Convergent selections when compact subspaces are countable
kind: implication
hypotheses: [weakly-compact-bounded, compact-sets-countable]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.of_countable_compacta
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
space with [only countable compact subsets](../properties/compact-sets-countable.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Each compact subspace [has a countable network](countable-implies-countable-network.md),
so is [sequentially compact](countable-network-countably-compact-imply-sequentially-compact.md).
The [selection criterion](weakly-compact-bounded-sequentially-compact-witnesses.md)
now applies. $\blacksquare$
