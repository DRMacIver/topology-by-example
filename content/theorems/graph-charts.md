---
name: 'Open product charts from moving subspaces'
kind: general
concerns: {properties: [locally-connected]}
status: lean
lean: TopologyByExample.MovesFibres.isOpenEmbedding
---
## Statement

Let $G\subseteq P\times X$ and let $D$ be open in $P$. Suppose
$H_b$ for $b\in D$ are homeomorphisms of $X$ with both $H_b(x)$ and
$H_b^{-1}(x)$ jointly continuous in $(b,x)$. If $H_b$ takes a fixed
subspace $S$ onto the fibre of $G$ at $b$, then
$(b,x)\mapsto(b,H_b(x))$ is an open embedding of $D\times S$ in $G$.

## Proof

Its image is the relatively open set $G\cap(D\times X)$.
The given continuity conditions give continuity of the map and of its
inverse $(b,y)\mapsto(b,H_b^{-1}(y))$ between the indicated subspaces. $\blacksquare$
