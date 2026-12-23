---
name: Sequential uniform metric bridge bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamUniformPort.sequentialSpace
concerns:
  spaces: [uniform-metric-bridge-port-bouquet-arens-square, uniform-metric-bridge-port-bouquet-omega-one]
---
## Statement

Let $Y$ be the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md), $P$ its set of apexes and $p_0$ a fixed apex. For a space $B$ let $X$ be the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $B$: a copy of $Y$ is attached at $p_0$ to every point $b\in B$, and all the copies share the other apexes. So $X=B\sqcup(P\setminus\{p_0\})\sqcup(B\times(Y\setminus P))$, with the maps $c_b:Y\to X$ given by $c_b(p_0)=b$, $c_b(q)=q$ for $q\in P\setminus\{p_0\}$ and $c_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $c_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/uniform-metric-bridge-port-bouquet-omega-one/index.md) is an example.

If $B$ is [sequential](../properties/sequential.md), then so is $X$.

## Proof

Let $A\subseteq X$ contain the limits of all convergent sequences of its points. The inclusion of $B$ and the maps $c_b$ are continuous, so $A\cap B$ and the sets $c_b^{-1}(A)$ have the same property in $B$ and in $Y$. The space $B$ is sequential, and so is the metrizable space $Y$. Hence $A\cap B$ is closed in $B$ and $c_b^{-1}(A)$ is closed in $Y$ for every $b$, and $A$ is closed in $X$ by the definition of the topology. $\blacksquare$
