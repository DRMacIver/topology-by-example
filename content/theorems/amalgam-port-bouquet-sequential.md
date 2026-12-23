---
name: Sequential amalgam port bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamPort.sequentialSpace
concerns:
  spaces: [amalgam-port-bouquet-omega-one, amalgam-port-bouquet-arens-square, amalgam-port-bouquet-discrete-naturals]
---
## Statement

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), $K$ its countable core, $y_0$ a fixed point of $Y\setminus K$ and $P=K\cup\{y_0\}$. For a nonempty space $B$ let $X$ be the *amalgam port bouquet* over $B$: a copy of $Y$ is attached at $y_0$ to every point $b\in B$, and all the copies share the points of $K$. So $X=B\sqcup K\sqcup(B\times(Y\setminus P))$, with the maps $\iota_b:Y\to X$ given by $\iota_b(y_0)=b$, $\iota_b(k)=k$ for $k\in K$ and $\iota_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/amalgam-port-bouquet-omega-one/index.md) is an example.

If $B$ is [sequential](../properties/sequential.md), then so is $X$.

## Proof

Let $A\subseteq X$ contain the limits of all convergent sequences of its points. The inclusion of $B$ and the maps $\iota_b$ are continuous, so $A\cap B$ and the sets $\iota_b^{-1}(A)$ have the same property in $B$ and in $Y$. The space $B$ is sequential, and so is the metrizable space $Y$. Hence $A\cap B$ is closed in $B$ and $\iota_b^{-1}(A)$ is closed in $Y$ for every $b$, and $A$ is closed in $X$ by the definition of the topology. $\blacksquare$
