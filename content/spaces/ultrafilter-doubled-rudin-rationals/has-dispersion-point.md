---
value: false
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals.not_hasDispersionPoint
---
## Proof

For any point $p \in X$, the set $S = \mathbb{N} \setminus \{p\} \subseteq X \setminus \{p\}$ belongs to $\mathcal{F}$ (since $\mathcal{F}$ is free). Because every open set meeting $S$ intersects $\mathbb{N}$ in a member of $\mathcal{F}$, any two open sets meeting $S$ intersect in $S$, so $S$ is connected. Since $\mathcal{F}$ contains no finite sets, $S$ is infinite and in particular has at least two points. Thus $X \setminus \{p\}$ is not totally disconnected, and $X$ has no dispersion point. $\blacksquare$
