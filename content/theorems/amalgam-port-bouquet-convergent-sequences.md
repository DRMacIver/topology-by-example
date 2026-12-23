---
name: Convergent sequences in amalgam port bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamPort.not_sequentiallyDiscreteSpace
concerns:
  spaces: [amalgam-port-bouquet-tychonoff-corkscrew, amalgam-port-bouquet-bing-example-h, amalgam-port-bouquet-omega-one, amalgam-port-bouquet-arens-square, amalgam-port-bouquet-deleted-tychonoff-plank, amalgam-port-bouquet-omega-one-plus-one, amalgam-port-bouquet-discrete-naturals]
---
## Statement

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), $K$ its countable core, $y_0$ a fixed point of $Y\setminus K$ and $P=K\cup\{y_0\}$. For a nonempty space $B$ let $X$ be the *amalgam port bouquet* over $B$: a copy of $Y$ is attached at $y_0$ to every point $b\in B$, and all the copies share the points of $K$. So $X=B\sqcup K\sqcup(B\times(Y\setminus P))$, with the maps $\iota_b:Y\to X$ given by $\iota_b(y_0)=b$, $\iota_b(k)=k$ for $k\in K$ and $\iota_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/amalgam-port-bouquet-omega-one/index.md) is an example.

The bouquet $X$ is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

The space $Y$ is metrizable and [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md) with more than one point, so $y_0$ is not isolated and is the limit of a sequence $(y_n)$ in $Y\setminus\{y_0\}$. For $b\in B$ the map $\iota_b$ is continuous and injective. So the points $\iota_b(y_n)$ converge to $b$ and are all different from $b$. $\blacksquare$
