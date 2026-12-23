---
name: Amalgam port bouquets are semiregular
kind: general
status: lean
lean: TopologyByExample.LiphamPort.semiregularSpace
concerns:
  spaces: [amalgam-port-bouquet-tychonoff-corkscrew, amalgam-port-bouquet-bing-example-h, amalgam-port-bouquet-omega-one, amalgam-port-bouquet-arens-square, amalgam-port-bouquet-deleted-tychonoff-plank, amalgam-port-bouquet-omega-one-plus-one, amalgam-port-bouquet-discrete-naturals]
---
## Statement

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), $K$ its countable core, $y_0$ a fixed point of $Y\setminus K$ and $P=K\cup\{y_0\}$. For a nonempty space $B$ let $X$ be the *amalgam port bouquet* over $B$: a copy of $Y$ is attached at $y_0$ to every point $b\in B$, and all the copies share the points of $K$. So $X=B\sqcup K\sqcup(B\times(Y\setminus P))$, with the maps $\iota_b:Y\to X$ given by $\iota_b(y_0)=b$, $\iota_b(k)=k$ for $k\in K$ and $\iota_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/amalgam-port-bouquet-omega-one/index.md) is an example.

The bouquet $X$ is [semiregular](../properties/semiregular.md), whatever the space $B$.

## Proof

Let $S=B\cup K$. It is a closed subspace of $X$, the topological sum of $B$ and the discrete space $K$. Since $Y$ is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and $P$ is closed and discrete, there are open sets $D_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family. It is enough to find, for every open $W\subseteq X$ and $x\in W$, an open set $G\ni x$ such that the interior of $\overline G$ is contained in $W$: then the regular open sets form a base.

Let $x=\iota_b(y)$ with $y\notin P$. Choose an open $U\ni y$ in $Y$ whose closure is contained in $\iota_b^{-1}(W)\setminus P$. The set $\iota_b(U)$ is open in $X$, the set $\iota_b(\overline U)$ is closed in $X$, and it is contained in $W$.

Let $x\in S$, and put $V=W\cap S$. For all $b\in B$ and $q\in P$ with $\iota_b(q)\in V$ choose an open $U_{b,q}\ni q$ in $Y$ with $\overline{U_{b,q}}\subseteq D_q\cap\iota_b^{-1}(W)$. Let $G$ be the union of $V$ and of all the sets $\iota_b(U_{b,q})$. It is open, because $\iota_b^{-1}(G)$ is the union of the sets $U_{b,q}$. For each $b$ the closures of the sets $U_{b,q}$ form a discrete family, so the union of $S$ and all the sets $\iota_b(\overline{U_{b,q}})$ is closed, and it contains $\overline G$. Hence $\overline G\setminus S\subseteq W$. Now let $s\in S$ be an interior point of $\overline G$, and write $s=\iota_b(q)$ with $b\in B$ and $q\in P$. The space $Y$ is [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md) with more than one point, so $q$ is not isolated. So there is a point $y\in D_q\setminus P$ with $\iota_b(y)\in\overline G$. It lies in some $\overline{U_{b,q'}}\subseteq D_{q'}$ with $\iota_b(q')\in V$. As $D_q$ and $D_{q'}$ intersect, $q=q'$, and so $s\in V\subseteq W$. $\blacksquare$
