---
value: true
status: lean
lean: TopologyByExample.InterlockingInterval.injectivelyPathConnectedSpace
---
Let $x, y \in X$ be distinct points. Because $X$ is [Alexandrov](alexandrov.md), $x$ and $y$ have smallest open neighbourhoods $U_x$ and $U_y$. Each of $U_x$ and $U_y$ [contains an initial interval](results/open-sets-contain-initial-intervals.md), so there is $m \ge 1$ such that $(0, \tfrac1m) \subseteq U_x \cap U_y$.

Choose a nondegenerate closed interval $[a, b] \subseteq (0, \min(\tfrac1m, x, y))$, so that $[a, b] \subseteq (0, 1) \subseteq X$ and $x, y \notin [a, b]$. The affine bijection $\gamma_0 : [0, 1] \to [a, b]$ given by $\gamma_0(s) = (1 - s)a + sb$ is injective and continuous into $X$: for each generating set $S_n = (0, \tfrac1n) \cup (n, n + 1)$, its preimage in $[a, b] \subseteq (0, 1)$ is $\{t \in [a, b] : t < \tfrac1n\}$, which is open in the Euclidean topology on $[a, b]$.

Every neighbourhood of $x$ contains $U_x \supseteq [a, b]$, and likewise every neighbourhood of $y$ contains $U_y \supseteq [a, b]$. Since $x, y \notin [a, b]$, [replacing the endpoints of $\gamma_0$](../../theorems/specializing-arc-endpoints.md) with $x$ and $y$ yields an injective continuous map from $[0, 1]$ to $X$ joining $x$ to $y$. $\blacksquare$
