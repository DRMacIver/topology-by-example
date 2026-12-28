---
name: Convergent selections in weakly compact-bounded $\sigma$-discrete spaces
kind: implication
hypotheses: [sigma-discrete, weakly-compact-bounded]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CompactRefinements.selective
lean_proof: TopologyByExample.CompactRefinements.selective (.inr inferInstance) h2
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Intersecting a countable discrete cover with a subspace shows that the subspace is again $\sigma$-discrete.
Thus every compact subspace is
[sequentially compact](compact-discrete-covers-sequential-compactness.md).
This [suffices for convergent selections](weakly-compact-bounded-sequentially-compact-witnesses.md).
$\blacksquare$
