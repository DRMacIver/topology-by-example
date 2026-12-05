---
value: false
status: lean
lean: TopologyByExample.CompactUltrafilterTopology.not_hasDispersionPoint
---
## Proof

Let $p \in X$, and set $A = \mathbb{N} \setminus \{p\}$. Because $\mathbb{N}$ is infinite, $A$ has at least two points. For any two open sets $U, V \subseteq X$ meeting $A$, both $U \cap \mathbb{N}$ and $V \cap \mathbb{N}$ belong to $\mathcal{F}$. Since $\mathcal{F}$ is free, $\mathbb{N} \setminus \{p\} \in \mathcal{F}$, so $U \cap V \cap A = (U \cap \mathbb{N}) \cap (V \cap \mathbb{N}) \cap (\mathbb{N} \setminus \{p\}) \in \mathcal{F}$ is nonempty. Hence $A$ is a connected subset of $X \setminus \{p\}$ with at least two points, so $p$ is not a dispersion point. $\blacksquare$
