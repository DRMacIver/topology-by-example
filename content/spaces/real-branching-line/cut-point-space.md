---
value: true
status: lean
lean: TopologyByExample.RealBranchingLine.cutPointSpace
---
The space is [connected](connected.md). Let $q = c_i(t) \in X$.
- If $t < 0$, then $p^{-1}(\{t\}) = \{q\}$ (since all branches coincide at negative coordinates), so the continuous projection $p$ maps $X \setminus \{q\}$ onto the disconnected space $\mathbb{R} \setminus \{t\}$. Hence $X \setminus \{q\}$ is disconnected.
- If $t \ge 0$, the open sets $c_i((t, \infty))$ and $c_i((-\infty, t)) \cup \bigcup_{j \neq i} c_j(\mathbb{R})$ partition $X \setminus \{q\}$ into two disjoint nonempty open sets containing $c_i(t + 1)$ and $c_i(t - 1)$, respectively. $\blacksquare$
