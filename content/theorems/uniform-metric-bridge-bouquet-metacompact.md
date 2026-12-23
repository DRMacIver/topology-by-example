---
name: Metacompactness of uniform metric bridge bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamUniformPort.metacompactSpace_iff
concerns:
  spaces: [uniform-metric-bridge-port-bouquet-arens-square, uniform-metric-bridge-port-bouquet-bing-example-h, uniform-metric-bridge-port-bouquet-deleted-tychonoff-plank, uniform-metric-bridge-port-bouquet-omega-one, uniform-metric-bridge-port-bouquet-tychonoff-corkscrew]
---
## Statement

Let $Y$ be the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), $P$ its set of apexes and $p_0$ a fixed apex. For a nonempty space $B$ let $X$ be the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $B$: a copy of $Y$ is attached at $p_0$ to every point $b\in B$, and all the copies share the other apexes. So $X=B\sqcup(P\setminus\{p_0\})\sqcup(B\times(Y\setminus P))$, with the maps $c_b:Y\to X$ given by $c_b(p_0)=b$, $c_b(q)=q$ for $q\in P\setminus\{p_0\}$ and $c_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $c_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/uniform-metric-bridge-port-bouquet-omega-one/index.md) is an example.

The bouquet $X$ is [metacompact](../properties/metacompact.md) if and only if $B$ is.

## Proof

The space $B$ is closed in $X$, and metacompactness passes to closed subspaces. Conversely, let $B$ be metacompact. Let $S=B\cup(P\setminus\{p_0\})$. It is a closed subspace of $X$, the topological sum of $B$ and the discrete space $P\setminus\{p_0\}$. Since $Y$ is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md) and $P$ is closed and discrete, there are open sets $D_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family. The space $S$ is metacompact.

Let $N$ consist of $S$ and of the points $c_b(y)$ with $b\in B$ and $y\in\bigcup_qD_q$. Define $r:N\to S$ by $r(c_b(y))=c_b(q)$ for $y\in D_q$. For an open $V\subseteq S$ the set $r^{-1}(V)$ meets $S$ in $V$, and its inverse image under $c_b$ is the union of the sets $D_q$ with $c_b(q)\in V$. So $N$ is open, and $r$ is continuous. It is the identity on $S$.

Let $\mathcal U$ be an open cover of $X$. There is a point-finite open cover $\{V_U:U\in\mathcal U\}$ of $S$ with $V_U\subseteq U$. The sets $U\cap r^{-1}(V_U)$ are open in $X$ and cover $S$, and they form a point-finite family since $r(x)$ lies in only finitely many of the sets $V_U$. The complement of $S$ is open in $X$ and is the topological sum of the copies $c_b(Y\setminus P)$ of a metrizable space. So it is metrizable, and the traces of the members of $\mathcal U$ on it have a point-finite open refinement. The two families together form a point-finite open refinement of $\mathcal U$. $\blacksquare$
