---
name: 'Holomorphy from a dense set of sections'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.differentiableOn_of_dense_sections
---
## Statement

Let $U\subseteq\mathbb C$ be open and $X$ a topological space.
Suppose $m:\mathbb C\times X\to\mathbb C$ is continuous at every point
of $U\times X$ and $b\mapsto m(b,x)$ is holomorphic on $U$ for $x$
in a dense subset $S$ of $X$. Then it is holomorphic there for every $x$.

## Proof

Fix $x$ and a closed disc $D\subset U$. For each $\varepsilon>0$, joint
continuity gives a neighbourhood of each $b\in D$ and a neighbourhood of
$x$ on whose product $|m(a,y)-m(a,x)|<\varepsilon$. Cover $D$ by finitely
many of the first neighbourhoods and intersect the corresponding second
ones. Pick $y$ there in $S$. Doing this for $\varepsilon=1/n$ gives uniform
approximation on $D$ by holomorphic sections. The uniform limit theorem
gives holomorphy in the interior of $D$, and these interiors cover $U$. $\blacksquare$
