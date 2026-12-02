---
name: Embeddings from small-fibre approximations
kind: general
status: lean
lean: TopologyByExample.SmallFiberEmbeddings.exists_embedding
---
## Statement

Let $X$ be a compact metric space, let $Y$ be a complete metric space,
and let $\mathcal F$ be a nonempty family of continuous maps $X\to Y$.
Suppose that for every $f\in\mathcal F$ and $\varepsilon,\eta>0$, there
is $g\in\mathcal F$ such that
$$\sup_{x\in X}d(f(x),g(x))<\varepsilon,$$
and any two points in one fibre of $g$ are at distance less than $\eta$.
Then $X$ has a closed topological embedding in $Y$.

## Proof

A continuous map with this fibre bound has a positive
separation bound on pairs at distance at least $\eta$ in $X$:
[compact small fibres give uniform control](compact-small-fibers-uniform-control.md).
Choose maps $u_n\in\mathcal F$ with fibre bounds $1/(n+1)$,
and choose $r_n>0$ so that
$$d(x,y)\ge1/(n+1)\ \Longrightarrow\ d(u_n(x),u_n(y))>2r_n.$$
When choosing $u_{n+1}$, make its uniform distance from $u_n$ at most
$r_i/(2\cdot2^n)$ for every $i\le n$. Only finitely many positive bounds
are imposed at each step, so the approximation hypothesis supplies the
next map.

The geometric estimate for $i=0$ makes $(u_n)$ uniformly Cauchy.
Completeness of $Y$ gives a continuous uniform limit $u$. For each fixed
$i$, the tail estimate gives $\sup_xd(u_i(x),u(x))\le r_i$.
If $x\ne y$, choose $i$ with $1/(i+1)<d(x,y)$. Equality $u(x)=u(y)$
would give $d(u_i(x),u_i(y))\le2r_i$, contradicting the retained
separation bound. Hence $u$ is injective. Compactness makes it a closed
topological embedding. $\blacksquare$
