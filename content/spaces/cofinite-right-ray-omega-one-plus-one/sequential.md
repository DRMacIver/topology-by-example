---
value: false
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_sequential
---
Let $A = [0, \omega_1)$ be the set of countable ordinals. Every nonempty open set [contains a tail of countable ordinals](results/open-tails.md), so $A$ is dense in $X$ and, being a proper subset, is not closed. However, $A$ is *sequentially closed* (every convergent sequence in $A$ has its limit in $A$): any sequence $(\alpha_n)_{n \in \mathbb{N}}$ in $A$ has a countable upper bound $\beta < \omega_1$, so the basic open neighbourhood $[\beta + 1, \omega_1]$ of $\omega_1$ is disjoint from the sequence. Thus no sequence in $A$ converges to $\omega_1$, so every limit of a sequence in $A$ belongs to $A$. Therefore $X$ is not sequential. $\blacksquare$
