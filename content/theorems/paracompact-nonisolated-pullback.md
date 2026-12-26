---
name: Testing paracompactness at nonisolated points
kind: general
concerns:
  properties: [paracompact, hereditarily-paracompact, has-isolated-point]
status: lean
lean: TopologyByExample.MichaelModification.paracompact_of_pullback
---
## Statement

Let $f:Y\to X$ be continuous and let $X$ be
[hereditarily paracompact](../properties/hereditarily-paracompact.md).
Suppose that at each nonisolated $y\in Y$ the preimages of
neighbourhoods of $f(y)$ form a local base. Then $Y$ is
[paracompact](../properties/paracompact.md).

## Proof

Given an open cover $(U_i)_{i\in I}$ of $Y$, let $W_i$ be the union of
the open sets $W$ in $X$ with $f^{-1}(W)\subseteq U_i$. Write
$G=\bigcup_i W_i$. Every nonisolated $y$ lies in $f^{-1}(G)$. Indeed,
for an $i$ with $y\in U_i$ the local base condition gives an open
neighbourhood of $f(y)$ with preimage contained in $U_i$.

The subspace $G$ is paracompact, so take a locally finite open
refinement of its cover by the $W_i$. Its members are open in $X$
since $G$ is open there. Their preimages refine the given cover and
cover $f^{-1}(G)$. Add the open singletons of all points outside
$f^{-1}(G)$.

At any point of $f^{-1}(G)$ a neighbourhood inside it meets only
finitely many preimages by local finiteness in $G$ and continuity.
It meets none of the added singletons. At each other point the
singleton meets only itself. $\blacksquare$
