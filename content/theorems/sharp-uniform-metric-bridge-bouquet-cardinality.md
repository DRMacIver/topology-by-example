---
name: The number of points of sharp uniform metric bridge bouquets over small spaces
kind: general
status: lean
lean: TopologyByExample.MetricBridge.sharpUniform_cardinality
concerns:
  spaces: [sharp-uniform-metric-bridge-bouquet-arens-square, sharp-uniform-metric-bridge-bouquet-deleted-rational-bernstein-niemytzki-corkscrew, sharp-uniform-metric-bridge-bouquet-mad-psi-space, sharp-uniform-metric-bridge-bouquet-omega-one, sharp-uniform-metric-bridge-bouquet-pol-space, sharp-uniform-metric-bridge-bouquet-michael-line, sharp-uniform-metric-bridge-bouquet-sorgenfrey-line]
---
## Statement

Let $Y$ be the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), $P$ its set of apexes and $p_0$ a fixed apex. For a space $B$ let $X$ be the [sharp uniform metric bridge bouquet](../operators/sharp-uniform-metric-bridge-bouquet.md) over $B$. Its points are those of $B$, the apexes $q\in P\setminus\{p_0\}$ and the pairs $(b,y)$ with $b\in B$ and $y\in Y\setminus P$. For $b\in B$ let $c_b:Y\to X$ be the map with $c_b(p_0)=b$, $c_b(q)=q$ for $q\in P\setminus\{p_0\}$ and $c_b(y)=(b,y)$ otherwise.

If $1\le|B|\le\mathfrak c$, then $X$ has exactly $2^{\aleph_1}$ points.

## Proof

The tree $Y$ [has exactly $2^{\aleph_1}$ points](../spaces/uniform-metric-bridge-tree/cardinality-c.md). Since $B$ is nonempty, there is a map $c_b$. It is injective, so $|X|\ge2^{\aleph_1}$. The images of the maps $c_b$ cover $X$, the shared apexes included because $B\ne\emptyset$, so $|X|\le|B|\cdot2^{\aleph_1}\le\mathfrak c\cdot2^{\aleph_1}=2^{\aleph_1}$. $\blacksquare$
