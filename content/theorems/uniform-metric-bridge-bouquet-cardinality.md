---
name: The number of points of uniform metric bridge bouquets over small spaces
kind: general
status: lean
lean: TopologyByExample.LiphamUniformPort.cardinality
concerns:
  spaces: [uniform-metric-bridge-port-bouquet-arens-square, uniform-metric-bridge-port-bouquet-deleted-tychonoff-plank, uniform-metric-bridge-port-bouquet-omega-one, uniform-metric-bridge-port-bouquet-tychonoff-corkscrew]
---
## Statement

Let $Y$ be the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), $P$ its set of apexes and $p_0$ a fixed apex. For a space $B$ let $X$ be the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $B$: a copy of $Y$ is attached at $p_0$ to every point $b\in B$, and all the copies share the other apexes. So $X=B\sqcup(P\setminus\{p_0\})\sqcup(B\times(Y\setminus P))$, with the maps $c_b:Y\to X$ given by $c_b(p_0)=b$, $c_b(q)=q$ for $q\in P\setminus\{p_0\}$ and $c_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $c_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/uniform-metric-bridge-port-bouquet-omega-one/index.md) is an example.

If $1\le|B|\le\mathfrak c$, then $X$ has exactly $2^{\aleph_1}$ points.

## Proof

The tree $Y$ [has exactly $2^{\aleph_1}$ points](../spaces/uniform-metric-bridge-tree/cardinality-c.md). Since $B$ is nonempty, there is a map $c_b$. It is injective, so $|X|\ge2^{\aleph_1}$. The images of the maps $c_b$ cover $X$, the shared apexes included because $B\ne\emptyset$, so $|X|\le|B|\cdot2^{\aleph_1}\le\mathfrak c\cdot2^{\aleph_1}=2^{\aleph_1}$. $\blacksquare$
