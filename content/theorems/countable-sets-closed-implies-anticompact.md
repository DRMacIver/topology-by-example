---
name: 'Spaces with closed countable sets are anticompact'
kind: implication
hypotheses: [countable-sets-closed]
conclusion: anticompact
status: lean
lean: TopologyByExample.anticompact_of_countableSetsClosed
---
## Statement

Spaces with closed countable sets are anticompact.

## Proof

Suppose some compact subspace contains a countably infinite set $D$.
Every subset of $D$ is countable and hence closed in the ambient space.
Thus $D$ is closed and discrete, contradicting compactness of the
subspace. $\blacksquare$
