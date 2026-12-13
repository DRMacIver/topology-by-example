---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_completelyNormalSpace
---
## Proof

Let $a = (0, 0)$, $b = (1, -1)$, and $c = (2, -1)$, and consider the three-point subspace $S = \{a, b, c\} \subseteq X$. Since $c(1) = 0$ and $c(2) = -1$, we have $a \le c$ and $b \le c$, while $a$ and $b$ are incomparable ($0 + c(1) = 0 > -1$). Because every principal lower set $\downarrow u$ is closed in $X$, the singletons $\{a\} = S \cap \downarrow a$ and $\{b\} = S \cap \downarrow b$ are disjoint closed subsets of $S$. However, any open set in $S$ containing $a$ (respectively $b$) is upward-closed in $S$ and therefore contains $c$. Thus $\{a\}$ and $\{b\}$ cannot be separated by disjoint open sets in $S$, so $S$ is not normal and $X$ is not completely normal. $\blacksquare$
