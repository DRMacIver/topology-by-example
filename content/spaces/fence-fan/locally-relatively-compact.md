---
value: false
status: lean
lean: TopologyByExample.Spaces.FenceFan.not_locallyRelativelyCompactSpace
---
Every open neighbourhood $U$ of the apex contains $T_N$ for some $N$. Its closure contains the set $E_N = \{e(A, N) : A \subseteq \mathbb{R}\}$, which is closed with no accumulation point by the argument on the page proving that the space is [not limit point compact](limit-point-compact.md) (with $T_{N+1}$ in place of $T_1$). An infinite closed set with no accumulation point is not compact: the sets $S(A, N)$ cover it, and each contains only one of its points. So $\overline{U}$ is not compact, since a closed subset of a compact set is compact. $\blacksquare$
