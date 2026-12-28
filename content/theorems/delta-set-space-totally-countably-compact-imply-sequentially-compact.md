---
name: Sequential compactness of totally countably compact $\Delta$-spaces
kind: implication
hypotheses: [delta-set-space, totally-countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactRefinements.totally
lean_proof: TopologyByExample.CompactRefinements.totally (.inl h1) h2
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
[$\Delta$-space](../properties/delta-set-space.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Each sequence has a subsequence contained in a compact set $K$.
Every subspace of a $\Delta$-space is a $\Delta$-space. Take open expansions in the larger space and restrict them to the subspace.
Thus $K$ is [sequentially compact](compact-discrete-covers-sequential-compactness.md)
and a further subsequence converges in $K$. $\blacksquare$
