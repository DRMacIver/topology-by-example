---
value: false
status: lean
lean: TopologyByExample.CompactUltrafilterDoubledCantor.not_hasDispersionPoint
---
## Proof

Let $p \in X$, and set $A = \mathbb{N} \setminus \{p\}$. Because $\mathbb{N}$ is infinite, $A$ has at least two points. Any two open sets $U, V \subseteq X$ meeting $A$ satisfy $U \cap \mathbb{N} \in \mathcal{F}$ and $V \cap \mathbb{N} \in \mathcal{F}$, and since $\mathcal{F}$ is free, $\mathbb{N} \setminus \{p\} \in \mathcal{F}$. Thus $U \cap V \cap A \in \mathcal{F}$ is nonempty, so $A$ is connected in $X \setminus \{p\}$. Hence $p$ is not a dispersion point. $\blacksquare$
