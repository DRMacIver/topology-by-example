---
name: 'An injection expanding short distances forces finiteness'
kind: general
concerns: {properties: [compact, metrizable]}
status: lean
lean: TopologyByExample.ExpandsShortDistances.finite
---
## Statement

Let $K$ be a compact subset of a metric space $X$ and $g:X\to X$ a continuous
map with $g(K)\subseteq K$ which is injective on $K$. Suppose there is $r>0$ such
that for $x,y\in K$
$$
0<d(x,y)\le r\quad\Longrightarrow\quad d(x,y)<d(g(x),g(y)).
$$
Then $K$ is finite.

## Proof

By compactness and injectivity, the images of pairs at distance at least
$r$ have distance at least some $\varepsilon>0$. Reduce $\varepsilon$ if
necessary so that $\varepsilon<r$. Once an orbit pair reaches distance
$\varepsilon$ or greater, it stays at least that far apart.

For distinct points at distance $s<\varepsilon$, the increase in distance
has a strictly positive minimum on the compact set of pairs at distances
in $[s,\varepsilon]$. Thus this pair reaches distance at least $\varepsilon$
in finite time. Cover $K$ by $N$ balls of radius $\varepsilon/2$. If $N+1$
distinct points existed, a common late iterate would separate all of them
by at least $\varepsilon$, contradicting the cover. $\blacksquare$
