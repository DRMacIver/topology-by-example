---
value: true
status: lean
lean: TopologyByExample.CofiniteNatChain.locallyConnectedSpace
---
## Proof

Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$.

*Case $x = \ell_{n, k} \in I_n$.* Set $V = U \cap I_n$. Then $V$ is an open neighbourhood of $x$ contained in $U$. Every nonempty subset of $V$ that is open in $V$ is cofinite in $I_n$, so any two nonempty open subsets of $V$ intersect. Thus $V$ is connected.

*Case $x = g_n$.* Set $V = U \cap S_n$, where $S_n = \{g_n\} \cup I_{n-1} \cup I_n$. Then $V$ is an open neighbourhood of $g_n$ contained in $U$. Both $V \cap (I_{n-1} \cup \{g_n\})$ and $V \cap (I_n \cup \{g_n\})$ are cofinite in infinite sets and therefore connected, and they share the point $g_n$. Hence their union $V$ is connected.

Thus every point has a neighbourhood basis of connected open sets, so $X$ is locally connected. $\blacksquare$
