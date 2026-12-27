---
name: No countable discrete cover
status: lean
lean: TopologyByExample.SouslinDowker.Point.not_sigma_discrete
---
## Statement

The space cannot be covered by countably many discrete subspaces.

## Proof

Given a countable cover $(D_i)$, apply the
[deciding level lemma](deciding-level.md) to the rank-zero traces
$Q_i=\{x:(x,0)\in D_i\}$ and take a corresponding
[level of simultaneous accumulation](simultaneous.md) $b$. For a node
$y$ at level $b$ take $i$ with $(y,0)\in D_i$. Its predecessor at
the deciding level has an extension in $Q_i$, so $Q_i$ is full above
that predecessor. Consequently every basic neighbourhood of $(y,0)$
contains another point of $D_i$ on its branch, of strictly smaller
height. Thus $D_i$ is not discrete. $\blacksquare$
