---
name: 'Covering properties at a retract with isolated complement'
kind: general
concerns:
  properties: [paracompact, countably-paracompact, metacompact, countably-metacompact]
status: lean
lean: TopologyByExample.IsolatedComplement.covering_iff
---
## Statement

Let $X$ be a closed subspace of $Y$ with a continuous retraction
$p:Y\to X$. Suppose every point of $Y\setminus X$ is isolated in $Y$.
Then $X$ and $Y$ agree on
[paracompactness](../properties/paracompact.md),
[countable paracompactness](../properties/countably-paracompact.md),
[metacompactness](../properties/metacompact.md) and
[countable metacompactness](../properties/countably-metacompact.md).

## Proof

All four properties pass to closed subspaces. For the converse, let
$\mathcal U$ be an open cover of $Y$, countable in the two countable
variants. Restrict it to $X$ and choose an open refinement $\mathcal V$
covering $X$, locally finite for the paracompactness conditions and
point-finite for the metacompactness conditions.

For each $V\in\mathcal V$ choose $U_V\in\mathcal U$ with $V\subseteq U_V$
and put $W_V=p^{-1}(V)\cap U_V$. The $W_V$ cover $X$, since $p$ fixes
each point of $X$. Taking preimages by a continuous map preserves both
local finiteness and point finiteness, and shrinking the individual
sets preserves them too.

The complement $D$ of $\bigcup_V W_V$ is closed and consists of isolated
points. Their singletons form a locally finite open family, since a
point outside $D$ has a neighbourhood disjoint from $D$. Adding these
singletons gives the required refinement on $Y$. $\blacksquare$
