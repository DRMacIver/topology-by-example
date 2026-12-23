---
name: Countable metacompactness of uniform metric bridge bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamUniformPort.countablyMetacompactSpace_iff
concerns:
  spaces: [uniform-metric-bridge-port-bouquet-arens-square, uniform-metric-bridge-port-bouquet-bing-example-h, uniform-metric-bridge-port-bouquet-deleted-tychonoff-plank, uniform-metric-bridge-port-bouquet-omega-one, uniform-metric-bridge-port-bouquet-tychonoff-corkscrew]
---
## Statement

Let $Y$ be the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), $P$ its set of apexes and $p_0$ a fixed apex. For a space $B$ let $X$ be the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $B$: a copy of $Y$ is attached at $p_0$ to every point $b\in B$, and all the copies share the other apexes. So $X=B\sqcup(P\setminus\{p_0\})\sqcup(B\times(Y\setminus P))$, with the maps $c_b:Y\to X$ given by $c_b(p_0)=b$, $c_b(q)=q$ for $q\in P\setminus\{p_0\}$ and $c_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $c_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/uniform-metric-bridge-port-bouquet-omega-one/index.md) is an example.

The bouquet $X$ is [countably metacompact](../properties/countably-metacompact.md) if and only if $B$ is.

## Proof

The space $B$ is closed in $X$, and countable metacompactness passes to closed subspaces. For the converse, if $B$ is empty, then every subset of $X$ is open, so $X$ is discrete and hence countably metacompact. If $B$ is nonempty, apply the [proof for metacompactness](uniform-metric-bridge-bouquet-metacompact.md) to countable open covers $\mathcal U$. It uses the covering property of $B$ only to shrink the cover of $B\cup(P\setminus\{p_0\})$ given by the traces of the members of $\mathcal U$, and this cover is countable. $\blacksquare$
