---
name: The countable chain condition fails in amalgam port bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamPort.not_countableChainCondition
concerns:
  spaces: [amalgam-port-bouquet-tychonoff-corkscrew, amalgam-port-bouquet-bing-example-h, amalgam-port-bouquet-omega-one, amalgam-port-bouquet-arens-square, amalgam-port-bouquet-deleted-tychonoff-plank, amalgam-port-bouquet-omega-one-plus-one, amalgam-port-bouquet-discrete-naturals]
---
## Statement

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), $K$ its countable core, $y_0$ a fixed point of $Y\setminus K$ and $P=K\cup\{y_0\}$. For a nonempty space $B$ let $X$ be the *amalgam port bouquet* over $B$: a copy of $Y$ is attached at $y_0$ to every point $b\in B$, and all the copies share the points of $K$. So $X=B\sqcup K\sqcup(B\times(Y\setminus P))$, with the maps $\iota_b:Y\to X$ given by $\iota_b(y_0)=b$, $\iota_b(k)=k$ for $k\in K$ and $\iota_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/amalgam-port-bouquet-omega-one/index.md) is an example.

The bouquet $X$ does not satisfy the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The map $\pi:X\to Y$ with $\pi(\iota_b(y))=y$ is a continuous surjection, so the inverse images of the members of an uncountable disjoint family of nonempty open subsets of $Y$ form such a family in $X$. The space $Y$ is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and [not separable](../spaces/cantor-tree-metric-amalgam/separable.md), and so it is not Lindelöf. A metrizable space that satisfies the countable chain condition is Lindelöf, so $Y$ has such a family. $\blacksquare$
