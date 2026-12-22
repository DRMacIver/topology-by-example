---
value: false
status: lean
lean: TopologyByExample.CpOrdinal.not_countablyParacompactSpace_pointwiseFunctionSpace
---
For $\alpha<\omega_1$ let $b_\alpha$ be the indicator function of $[0,\alpha]$, and for $S\subseteq\omega_1$ let $B_S=\{b_\alpha:\alpha\in S\}$. By [the proof that the space is not normal](normal.md), each set $B_S$ is closed, and if $S$ is uncountable and $U$ is an open set that contains $B_S$, then $\overline U$ contains $b_\gamma$ for all sufficiently large $\gamma<\omega_1$.

Partition $\omega_1$ into uncountable sets $S_0,S_1,\dots$, and let $F_n=\bigcup_{m\ge n}B_{S_m}$. The sets $F_n$ are closed and decreasing, and their intersection is empty. Let $G_n\supseteq F_n$ be open for each $n$. Then for each $n$ there is $\beta_n<\omega_1$ with $b_\gamma\in\overline{G_n}$ for all $\gamma\ge\beta_n$. Since [countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md), there is $\gamma<\omega_1$ with $\gamma\ge\beta_n$ for all $n$. Then $b_\gamma\in\bigcap_n\overline{G_n}$. By the [closed-sequence criterion](../../theorems/countably-paracompact-closed-sequence-criterion.md) the space is not countably paracompact. $\blacksquare$
