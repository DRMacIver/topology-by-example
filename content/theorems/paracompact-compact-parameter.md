---
name: Paracompactness from a compact parameter space
kind: general
concerns:
  properties: [compact, paracompact]
status: lean
lean: TopologyByExample.paracompact_of_compact_parameter
---
## Statement

Let $X$ be [paracompact](../properties/paracompact.md) and $K$
[compact](../properties/compact.md). Suppose $p:Y\to X$ and
$f:X\times K\to Y$ are continuous and every $y\in Y$ satisfies
$f(p(y),k)=y$ for some $k\in K$. Then $Y$ is paracompact.

## Proof

Given an open cover of $Y$, for each $x\in X$ take a finite
subfamily $F_x$ covering $f[\{x\}\times K]$. The inverse image of
its union is open and contains $\{x\}\times K$. By compactness of
$K$ it contains $W_x\times K$ for some open neighbourhood $W_x$ of $x$.
Thus $p^{-1}(W_x)$ is covered by $F_x$.

Take a locally finite open refinement of the cover by the $W_x$.
For each member $V$ choose $x$ with $V\subseteq W_x$ and intersect
$p^{-1}(V)$ with each member of $F_x$. These intersections cover $Y$
and refine the original cover. The inverse images of the $V$ form
a locally finite family by continuity of $p$, and each contributes
only finitely many sets, proving local finiteness. $\blacksquare$
