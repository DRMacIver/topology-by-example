---
name: Extremally disconnected locally pseudometrizable spaces have a partition topology
kind: implication
hypotheses: [extremally-disconnected, locally-pseudometrizable]
conclusion: partition-topology
status: lean
lean: TopologyByExample.partitionTopologySpace_of_extremallyDisconnected_of_locallyPseudoMetrizable
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) [locally pseudometrizable](../properties/locally-pseudometrizable.md) space has a [partition topology](../properties/partition-topology.md).

## Proof

Let $U \subseteq X$ be open and take $x \in \overline{U}$. Choose an open pseudometrizable neighbourhood $V$ of $x$ and fix a compatible pseudometric $d$ on $V$. We claim that the zero-distance set $B_0 = \{y \in V : d(y, x) = 0\}$ is a neighbourhood of $x$ in $V$. Otherwise, every open ball $B(x, \varepsilon)$ in $V$ contains a point $y$ with $d(y, x) > 0$. Recursively pick $y_0 \in V$ with $0 < d(y_0, x) < 1$, and for each $n \ge 1$ pick $y_n \in V$ with $0 < d(y_n, x) < \min\bigl(\frac{1}{n+1}, \frac{1}{3} d(y_{n-1}, x)\bigr)$. Then $d(y_n, x) < \frac{1}{n+1}$, so $y_n \to x$. Setting $r_n = \frac{1}{3} d(y_n, x)$, the open balls $B(y_n, r_n)$ are pairwise disjoint and open in $X$. Let $W = \bigcup_{k=0}^\infty B(y_{2k}, r_{2k})$. Then $W$ is open and $x \in \overline{W}$ (since $y_{2k} \in W$ and $y_{2k} \to x$), so by extremal disconnectedness $\overline{W}$ is an open neighbourhood of $x$ and therefore contains $y_{2k+1}$ for sufficiently large $k$. This contradicts that $B(y_{2k+1}, r_{2k+1})$ is an open neighbourhood of $y_{2k+1}$ disjoint from $W$.

Thus $B_0$ is a neighbourhood of $x$ in $X$, so it meets $U$ at some point $y \in U \cap V$ with $d(y, x) = 0$. Since every open ball around $y$ in $V$ contains $x$, the openness of $U \cap V$ yields $x \in U$. Hence every open set is closed. $\blacksquare$
