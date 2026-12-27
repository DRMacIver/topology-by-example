---
name: A graph criterion for connected families through the identity
status: lean
lean: TopologyByExample.PseudoArcConstruction.square_subset_graph_closure
---
## Statement

Let $T$ be any connected space and let $H:T\times P\to P$ be
continuous, with $H_a$ the identity of the pseudo-arc $P$ for
some $a\in T$. Write $H_c(x)=H(c,x)$. If a subcontinuum $B$
is not contained in $H_b(B)$ for some $b\in T$, then
$$
B\times B\ \subseteq\
\overline{\{(z,H_c(z)):z\in B,\ c\in T\}}.
$$

## Proof

When $B$ is a singleton use the identity. If $H_b(B)$ misses
$B$, apply the [graph theorem for disjoint images](moving-graphs.md).
In the remaining case $H_b(B)$ is a proper subcontinuum of $B$,
since [intersecting subcontinua are nested](hereditarily-indecomposable.md).

Take $x,y\in B$ and $\varepsilon>0$. The nondegenerate continuum
$B$ cannot be the union of two proper subcontinua, since they
would intersect and so be nested. There is a
[subcontinuum avoiding $H_b(B)$](../../../theorems/indecomposable-avoiding-subcontinuum.md)
that meets both open balls of radius $\varepsilon/2$ about $x$
and $y$. Call it $K$ and choose $s,t\in K$ in the respective
balls. Then $H_b(K)\subseteq H_b(B)$ misses $K$. Applying the
graph theorem for disjoint images on $K$ approximates $(s,t)$ by
a point $(z,H_c(z))$ within $\varepsilon/2$ in each coordinate.
Thus the graph point is within $\varepsilon$ of $(x,y)$ in the
maximum metric. $\blacksquare$
