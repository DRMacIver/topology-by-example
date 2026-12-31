---
value: true
status: lean
lean: TopologyByExample.ForkedRealLine.cutPointSpace
---
The space is [contractible](contractible.md) and hence connected. Every point $p \in X$ disconnects $X$:
- If $c(p) = r < 0$, the open sets $c^{-1}((-\infty, r))$ and $c^{-1}((r, \infty))$ partition $X \setminus \{p\}$ into two disjoint nonempty open sets containing $s_0(r - 1)$ and $s_0(r + 1)$, respectively.
- If $p = s_b(r)$ with $r \ge 0$, the open sets $s_b(\mathbb{R}) \cap c^{-1}((r, \infty))$ and $s_{1-b}(\mathbb{R}) \cup c^{-1}((-\infty, r))$ partition $X \setminus \{p\}$ into two disjoint nonempty open sets containing $s_b(r + 1)$ and $s_0(-1)$, respectively. $\blacksquare$
