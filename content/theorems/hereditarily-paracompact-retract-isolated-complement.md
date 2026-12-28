---
name: Hereditary paracompactness at a retract with isolated complement
kind: general
concerns: {properties: [hereditarily-paracompact]}
status: lean
lean: TopologyByExample.HereditarilyParacompactSpace.of_isolated_retract
---
## Statement

Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
subspace of $Y$ and $p:Y\to X$ a continuous retraction.
If every point of $Y\setminus X$ is isolated in $Y$, then $Y$
is hereditarily paracompact.

## Proof

Let $W\subseteq Y$. Write an open cover of $W$ as $(W\cap U_i)_{i\in I}$
with $U_i$ open in $Y$. The open subspace
$S=X\cap\bigcup_i U_i$ of $X$ is paracompact.
Take a locally finite open refinement $(V_i)_{i\in I}$ of its cover by
the sets $X\cap U_i$, with $V_i\subseteq U_i$.
We may keep the same indices by grouping the refining sets assigned
to each member of the cover and taking their union.

Each $V_i$ is open in $X$. The relatively open sets
$$
W\cap U_i\cap p^{-1}(V_i)
$$
cover $W\cap X$. They form a locally finite family at every point of
$W$ projecting into $S$ by continuity and local finiteness in $S$.
Each other point of $W$ is isolated and belongs to none of them.

Add the singletons of the remaining uncovered points. These singletons
are open and form a locally finite family, since each point already
covered has a neighbourhood disjoint from all of them.
This gives the required refinement. $\blacksquare$
