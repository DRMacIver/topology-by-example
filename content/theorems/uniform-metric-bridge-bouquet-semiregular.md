---
name: Uniform metric bridge bouquets are semiregular
kind: general
status: lean
lean: TopologyByExample.LiphamUniformPort.semiregularSpace
concerns:
  spaces: [uniform-metric-bridge-port-bouquet-arens-square, uniform-metric-bridge-port-bouquet-bing-example-h, uniform-metric-bridge-port-bouquet-deleted-tychonoff-plank, uniform-metric-bridge-port-bouquet-omega-one, uniform-metric-bridge-port-bouquet-tychonoff-corkscrew]
---
## Statement

Let $Y$ be the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), $P$ its set of apexes and $p_0$ a fixed apex. For a nonempty space $B$ let $X$ be the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $B$: a copy of $Y$ is attached at $p_0$ to every point $b\in B$, and all the copies share the other apexes. So $X=B\sqcup(P\setminus\{p_0\})\sqcup(B\times(Y\setminus P))$, with the maps $c_b:Y\to X$ given by $c_b(p_0)=b$, $c_b(q)=q$ for $q\in P\setminus\{p_0\}$ and $c_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $c_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/uniform-metric-bridge-port-bouquet-omega-one/index.md) is an example.

The bouquet $X$ is [semiregular](../properties/semiregular.md).

## Proof

Let $S=B\cup(P\setminus\{p_0\})$. It is a closed subspace of $X$, the topological sum of $B$ and the discrete space $P\setminus\{p_0\}$. Since $Y$ is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md) and $P$ is closed and discrete, there are open sets $D_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family. It is enough to find, for every open $W\subseteq X$ and $x\in W$, an open set $G\ni x$ such that the interior of $\overline G$ is contained in $W$: then the regular open sets form a base.

Let $x=c_b(y)$ with $y\notin P$. Choose an open $U\ni y$ in $Y$ whose closure is contained in $c_b^{-1}(W)\setminus P$. The set $c_b(U)$ is open in $X$, the set $c_b(\overline U)$ is closed in $X$, and it is contained in $W$.

Let $x\in S$, and put $V=W\cap S$. For all $b\in B$ and $q\in P$ with $c_b(q)\in V$ choose an open $U_{b,q}\ni q$ in $Y$ with $\overline{U_{b,q}}\subseteq D_q\cap c_b^{-1}(W)$. Let $G$ be the union of $V$ and of all the sets $c_b(U_{b,q})$. It is open, because $c_b^{-1}(G)$ is the union of the sets $U_{b,q}$. For each $b$ the closures of the sets $U_{b,q}$ form a discrete family, so the union of $S$ and all the sets $c_b(\overline{U_{b,q}})$ is closed, and it contains $\overline G$. Hence $\overline G\setminus S\subseteq W$. Now let $s\in S$ be an interior point of $\overline G$, and write $s=c_b(q)$ with $b\in B$ and $q\in P$. The space $Y$ is [connected](../spaces/uniform-metric-bridge-tree/biconnected.md) with more than one point, so $q$ is not isolated. So there is a point $y\in D_q\setminus P$ with $c_b(y)\in\overline G$. It lies in some $\overline{U_{b,q'}}\subseteq D_{q'}$ with $c_b(q')\in V$. As $D_q$ and $D_{q'}$ intersect, $q=q'$, and so $s\in V\subseteq W$. $\blacksquare$
