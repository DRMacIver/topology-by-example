---
value: false
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_locallyCompactSpace
---
Suppose $0 \in \mathbb{N}$ had a compact neighbourhood $K$ contained in the open set $\mathbb{N} \subseteq X$. Then $K$ contains an infinite set $A \in \mathcal{U}$. Splitting $A$ into two disjoint infinite subsets yields an infinite subset $B \subseteq A$ with $B \notin \mathcal{U}$, so $\mathbb{N} \setminus B \in \mathcal{U}$. The sets $V_b = \{b\} \cup (\mathbb{N} \setminus B)$ ($b \in \mathbb{N}$) form an open cover of $K$ in $X$ with no finite subcover, since each $V_b$ contains at most one element of the infinite subset $B \subseteq K$. Contradiction. Hence $X$ is not locally compact. $\blacksquare$
