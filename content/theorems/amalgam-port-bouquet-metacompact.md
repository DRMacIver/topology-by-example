---
name: Metacompactness of amalgam port bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamPort.metacompactSpace_iff
concerns:
  spaces: [amalgam-port-bouquet-tychonoff-corkscrew, amalgam-port-bouquet-bing-example-h, amalgam-port-bouquet-omega-one, amalgam-port-bouquet-arens-square, amalgam-port-bouquet-deleted-tychonoff-plank, amalgam-port-bouquet-omega-one-plus-one, amalgam-port-bouquet-discrete-naturals]
---
## Statement

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), $K$ its countable core, $y_0$ a fixed point of $Y\setminus K$ and $P=K\cup\{y_0\}$. For a nonempty space $B$ let $X$ be the *amalgam port bouquet* over $B$: a copy of $Y$ is attached at $y_0$ to every point $b\in B$, and all the copies share the points of $K$. So $X=B\sqcup K\sqcup(B\times(Y\setminus P))$, with the maps $\iota_b:Y\to X$ given by $\iota_b(y_0)=b$, $\iota_b(k)=k$ for $k\in K$ and $\iota_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/amalgam-port-bouquet-omega-one/index.md) is an example.

The bouquet $X$ is [metacompact](../properties/metacompact.md) if and only if $B$ is.

## Proof

The space $B$ is closed in $X$, and metacompactness passes to closed subspaces. Conversely, let $B$ be metacompact. Let $S=B\cup K$. It is a closed subspace of $X$, the topological sum of $B$ and the discrete space $K$. Since $Y$ is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and $P$ is closed and discrete, there are open sets $D_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family. The space $S$ is metacompact.

Let $N$ consist of $S$ and of the points $\iota_b(y)$ with $b\in B$ and $y\in\bigcup_qD_q$. Define $r:N\to S$ by $r(\iota_b(y))=\iota_b(q)$ for $y\in D_q$. For an open $V\subseteq S$ the set $r^{-1}(V)$ meets $S$ in $V$, and its inverse image under $\iota_b$ is the union of the sets $D_q$ with $\iota_b(q)\in V$. So $N$ is open, and $r$ is continuous. It is the identity on $S$.

Let $\mathcal U$ be an open cover of $X$. There is a point-finite open cover $\{V_U:U\in\mathcal U\}$ of $S$ with $V_U\subseteq U$. The sets $U\cap r^{-1}(V_U)$ are open in $X$ and cover $S$, and they form a point-finite family since $r(x)$ lies in only finitely many of the sets $V_U$. The complement of $S$ is open in $X$ and is the topological sum of the copies $\iota_b(Y\setminus P)$ of a metrizable space. So it is metrizable, and the traces of the members of $\mathcal U$ on it have a point-finite open refinement. The two families together form a point-finite open refinement of $\mathcal U$. $\blacksquare$
