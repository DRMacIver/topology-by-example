---
name: Homotopy invariance on prisms over singular simplices
kind: general
status: lean
lean: TopologyByExample.SimplexMaps.homologyMap_homotopy
---
## Statement

Let $X,Y$ be spaces and let $f,g\colon X\to Y$ be functions such that
$f\circ\sigma$ and $g\circ\sigma$ are continuous for every
[singular simplex](../glossary/singular-homology.md)
$\sigma\colon\Delta^m\to X$. Let $I=[0,1]$. Suppose that a function
$H\colon I\times X\to Y$ has $H(0,x)=f(x)$ and $H(1,x)=g(x)$, and that

$$
(t,u)\longmapsto H(t,\sigma(u))
$$

is continuous on $I\times\Delta^m$ for every such $\sigma$.

Then $f$ and $g$ induce the same map
$H_n(X;R)\to H_n(Y;R)$ on singular homology for every commutative
ring $R$ and every $n\ge 0$.

## Proof

Postcomposition with $f$ takes singular simplices to singular simplices
and commutes with restriction to faces. Extending linearly gives a map on
chains commuting with the boundary, hence a map on homology. The same
holds for $g$.

Give the path space $C(I,Y)$ the
[compact-open topology](../glossary/compact-open-topology.md).
Put $P(x)(t)=H(t,x)$. Testing on constant simplices shows that these
are paths. For each $\sigma$ the map $P\circ\sigma$ is continuous.
Indeed, let $K\subseteq I$ be compact and $V\subseteq Y$ open.
If $H(t,\sigma(u))\in V$ for all $t\in K$, continuity on the prism
gives a product neighbourhood of each $(t,u)$ on which the same
condition holds. A finite subcover of $K$ gives one neighbourhood
of $u$ working for every $t\in K$.

Thus $P$ also induces a map on singular homology. Evaluation
$e_t(\gamma)=\gamma(t)$ varies continuously with $(t,\gamma)$.
Indeed, when $\gamma(t)\in V$ choose a compact interval neighbourhood
$K$ of $t$ with $\gamma(K)\subseteq V$. Varying $t$ in $K$ and
$\gamma$ among paths carrying $K$ into $V$ keeps the value in $V$.
So $e_0$ and $e_1$ are homotopic and induce the same map by ordinary
homotopy invariance. Composing this map with $P_*$ gives both $f_*$
and $g_*$, since postcomposition on simplices respects composition of
functions. $\blacksquare$
