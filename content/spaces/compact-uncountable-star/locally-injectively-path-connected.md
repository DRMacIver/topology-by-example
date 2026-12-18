---
value: true
status: lean
lean: TopologyByExample.CompactUncountableStar.locallyInjectivelyPathConnectedSpace
---
## Proof

Let $z \in X$ and let $U$ be an open neighbourhood of $z$.

*Case $z = (r, u) \in Y$.* Since $\{r\}$ is open in $D$, there exists $\delta > 0$ such that $V = \{r\} \times \{v \in [0, 1) : |v - u| < \delta\} \subseteq U$. Then $V$ is an open neighbourhood of $z$ contained in $U$, and any two distinct points of $V$ are joined within $V$ by a linear segment.

*Case $z = \infty$.* The complement $K = Y \setminus U$ is compact in $Y$, so $F = \pi_1(K)$ is a finite subset of $D$. For each $r \in F$, the set $\{v \in [0, 1) : (r, v) \in K\}$ is compact in $[0, 1)$, hence bounded above by some $c_r \in (0, 1)$. Let $L = \bigcup_{r \in F} \{r\} \times [0, c_r]$, which is a finite union of compact sets and therefore compact in $Y$, and set $V = X \setminus L$. Then $V$ is an open neighbourhood of $\infty$ with $V \subseteq U$. Every radial path $\gamma_{r, u}$ from a point $(r, u) \in V \cap Y$ to $\infty$ has nondecreasing second coordinate and therefore stays inside $V$, and any linear segment between two points of $V$ on the same spike also stays inside $V$. Thus $V$ is injectively path connected. $\blacksquare$
