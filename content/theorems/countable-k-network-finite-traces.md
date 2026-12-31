---
name: 'Adding countably many points that meet each compact set finitely preserves countable $k$-networks'
kind: general
concerns:
  properties: [countable-k-network, compact]
status: lean
lean: TopologyByExample.CantorUltrafilter.countable_k
---
## Statement

Suppose $Y$ is closed in $X$, the set $D=X\setminus Y$ is countable,
and each compact subset of $X$ meets $D$ in a finite set.
Then $X$ has a [countable $k$-network](../properties/countable-k-network.md)
exactly when $Y$ does.

## Proof

*From $X$ to $Y$.* A $k$-network on $X$ restricts to one on $Y$.
Indeed a compact subset
of $Y$ is compact in $X$, and any relatively open neighbourhood of it
is the trace of an open one.

*From $Y$ to $X$.* Add to a countable $k$-network on $Y$ the singletons
of $D$. Given a compact $K\subseteq X$ and an open $U$ containing it,
cover $K\cap Y$ inside $U\cap Y$ by finitely many network members,
using closedness of $Y$. Add the singletons of $K\cap D$. $\blacksquare$
