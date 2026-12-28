---
name: Sequential compactness of totally countably compact $\sigma$-discrete spaces
kind: implication
hypotheses: [sigma-discrete, totally-countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactRefinements.totally
lean_proof: TopologyByExample.CompactRefinements.totally (.inr inferInstance) h2
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Each sequence has a subsequence contained in a compact set $K$.
Intersecting a countable discrete cover with a subspace shows that the subspace is again $\sigma$-discrete.
Thus $K$ is [sequentially compact](compact-discrete-covers-sequential-compactness.md)
and a further subsequence converges in $K$. $\blacksquare$
