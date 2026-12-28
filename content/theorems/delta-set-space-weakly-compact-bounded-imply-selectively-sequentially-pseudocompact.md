---
name: Convergent selections in weakly compact-bounded $\Delta$-spaces
kind: implication
hypotheses: [delta-set-space, weakly-compact-bounded]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CompactRefinements.selective
lean_proof: TopologyByExample.CompactRefinements.selective (.inl h1) h2
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
[$\Delta$-space](../properties/delta-set-space.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Every subspace of a $\Delta$-space is a $\Delta$-space. Take open expansions in the larger space and restrict them to the subspace.
Thus every compact subspace is
[sequentially compact](compact-discrete-covers-sequential-compactness.md).
This [suffices for convergent selections](weakly-compact-bounded-sequentially-compact-witnesses.md).
$\blacksquare$
