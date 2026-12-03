---
value: true
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.baire
---
Let $(U_n)_{n \in \mathbb{N}}$ be a sequence of dense open subsets of $X$, and let $V$ be a nonempty open set. Since $X$ is nonempty, each $U_n$ is nonempty, so $V$ and every $U_n$ [contain tails of countable ordinals](results/open-tails.md): there exist countable ordinals $\beta$ and $\beta_n$ ($n \in \mathbb{N}$) such that $[\beta, \omega_1) \subseteq V$ and $[\beta_n, \omega_1) \subseteq U_n$. The supremum $\gamma$ of the countable set $\{\beta\} \cup \{\beta_n : n \in \mathbb{N}\}$ is a countable ordinal, and $\gamma \in V \cap \bigcap_{n \in \mathbb{N}} U_n$. Hence $\bigcap_{n \in \mathbb{N}} U_n$ is dense in $X$. $\blacksquare$
