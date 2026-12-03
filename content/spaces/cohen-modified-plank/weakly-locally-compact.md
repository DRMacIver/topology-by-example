---
value: false
status: lean
lean: TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
---
Let $(\alpha, \omega_1)$ be any point on the top edge $E$, and let $K$ be a neighbourhood of $(\alpha, \omega_1)$ in $X$. Then $K$ contains a basic neighbourhood $L \times (\gamma, \omega_1]$ with $\alpha \in L$ and $\gamma < \omega_1$. Choose a strictly increasing sequence $(\delta_n)_{n \in \mathbb{N}}$ of countable ordinals above $\gamma$. The set $S = \{(\alpha, \delta_n) : n \in \mathbb{N}\}$ is an infinite countable subset of $K \setminus E$, so $S$ is [closed and discrete](results/countable-interior.md) in $X$. Since a closed subset of a compact set is compact and no infinite discrete set is compact, $K$ cannot be compact. Thus no point of $E$ has a compact neighbourhood, and $X$ is not weakly locally compact. $\blacksquare$
