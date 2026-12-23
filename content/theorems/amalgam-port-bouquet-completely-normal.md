---
name: Completely normal amalgam port bouquets
kind: general
status: lean
lean: TopologyByExample.LiphamPort.completelyNormalSpace
concerns:
  spaces: [amalgam-port-bouquet-bing-example-h, amalgam-port-bouquet-omega-one, amalgam-port-bouquet-omega-one-plus-one, amalgam-port-bouquet-discrete-naturals]
---
## Statement

Let $Y$ be the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), $K$ its countable core, $y_0$ a fixed point of $Y\setminus K$ and $P=K\cup\{y_0\}$. For a nonempty space $B$ let $X$ be the *amalgam port bouquet* over $B$: a copy of $Y$ is attached at $y_0$ to every point $b\in B$, and all the copies share the points of $K$. So $X=B\sqcup K\sqcup(B\times(Y\setminus P))$, with the maps $\iota_b:Y\to X$ given by $\iota_b(y_0)=b$, $\iota_b(k)=k$ for $k\in K$ and $\iota_b(y)=(b,y)$ otherwise, and a set $U\subseteq X$ is open if $U\cap B$ is open in $B$ and $\iota_b^{-1}(U)$ is open in $Y$ for every $b\in B$. The [bouquet over the countable ordinals](../spaces/amalgam-port-bouquet-omega-one/index.md) is an example.

If $B$ is [completely normal](../properties/completely-normal.md), then so is $X$.

## Proof

Let $E$ and $F$ be separated subsets of $X$, that is, $\overline E\cap F=E\cap\overline F=\varnothing$. The set $S=B\cup K$ is the topological sum of $B$ and a discrete space, so it is completely normal, and there are disjoint open subsets $V\supseteq E\cap S$ and $V'\supseteq F\cap S$ of $S$. Replacing $V$ by $V\setminus\overline F$ and $V'$ by $V'\setminus\overline E$, we may assume that $V\cap\overline F=V'\cap\overline E=\varnothing$.

Fix $b\in B$, and let $Q_b$ and $Q'_b$ be the sets of all $q\in P$ with $\iota_b(q)\in V$ and with $\iota_b(q)\in V'$. They are closed in $Y$, as are all subsets of $P$. So the sets $\iota_b^{-1}(E)\cup Q_b$ and $\iota_b^{-1}(F)\cup Q'_b$ are separated in $Y$. The metrizable space $Y$ is completely normal, and so there are disjoint open sets $G_b$ and $G'_b$ that contain them. Remove the closed set $P\setminus Q_b$ from $G_b$ and $P\setminus Q'_b$ from $G'_b$. As $E\cap S\subseteq V$ and $F\cap S\subseteq V'$, the new sets still contain $\iota_b^{-1}(E)$ and $\iota_b^{-1}(F)$, and now $G_b\cap P=Q_b$ and $G'_b\cap P=Q'_b$.

The union of $V$ and all $\iota_b(G_b)$ meets $S$ in $V$ and has inverse image $G_b$ under $\iota_b$, so it is open. In the same way the union of $V'$ and all $\iota_b(G'_b)$ is open. These two sets are disjoint and contain $E$ and $F$. $\blacksquare$
