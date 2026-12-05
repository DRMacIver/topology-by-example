---
value: false
status: lean
lean: TopologyByExample.CompactUltrafilterCantor.not_hasDispersionPoint
---
## Proof

Let $p \in X$, and set $D = \mathbb{N} \setminus \{p\}$. Because $\mathbb{N}$ is infinite, $D$ has at least two points. Any two open sets $U, V \subseteq X$ meeting $D$ satisfy $U \cap \mathbb{N} \in \mathcal{F}$ and $V \cap \mathbb{N} \in \mathcal{F}$ by condition 1, and $\mathbb{N} \setminus \{p\} \in \mathcal{F}$ because $\mathcal{F}$ is free. Hence $U \cap V \cap D \in \mathcal{F}$ is nonempty, so $D$ is a connected subset of $X \setminus \{p\}$ with at least two points. Therefore $p$ is not a dispersion point of $X$. $\blacksquare$
