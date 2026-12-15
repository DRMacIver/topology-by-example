---
value: false
status: lean
lean: TopologyByExample.CircleHalfPlaneCluster.Space.not_trivialFirstHomologySpace
---
The inclusion $i : S^1 \hookrightarrow (E, \tau)$ is continuous because $\tau$ is coarser than the
Euclidean topology. The map $r : (E, \tau) \to S^1$ that is the identity on $S^1$ and constant $o$
on $H$ is Euclidean-continuous; moreover, for any open $V \subseteq S^1$, $r^{-1}(V)$ contains $H$
(and hence all of $D$) if $o \in V$, and misses $H$ (and hence $D$) if $o \notin V$, so $r$ is
$\tau$-continuous. Since $r \circ i = \mathrm{id}_{S^1}$, the induced map
$r_* \circ i_* = \mathrm{id}$ on $H_1(S^1; \mathbb{Z})$. Because
$H_1(S^1; \mathbb{Z}) \ne 0$ (as in the [circle](../circle/trivial-first-homology.md)), we have
$H_1(E, \tau; \mathbb{Z}) \ne 0$. $\blacksquare$
