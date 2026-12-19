---
name: Local connectedness in extremally disconnected hereditarily paracompact $k_1$-spaces
kind: implication
hypotheses: [extremally-disconnected, hereditarily-paracompact, k1-space]
conclusion: locally-connected
status: lean
lean: TopologyByExample.StoneClasses.locally_connected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$k_1$-space](../properties/k1-space.md) is
[locally connected](../properties/locally-connected.md).

## Proof

Group points by membership in clopen sets. By the
[coherence proof](extremally-disconnected-hereditarily-paracompact-implies-coherent.md),
each class meets every compact set in a relatively open set. Applying
the $k_1$ test to its complement shows that each class is open. Therefore
each point has a basis of open neighbourhoods whose points belong to the
same clopen sets. Let $V$ be one such
neighbourhood. Every nonempty relatively open subset of $V$ is open
in the ambient space. Its closure is clopen and meets $V$, so it
contains $V$. Thus every nonempty open subset of $V$ is dense in $V$,
which implies that $V$ is connected. $\blacksquare$
