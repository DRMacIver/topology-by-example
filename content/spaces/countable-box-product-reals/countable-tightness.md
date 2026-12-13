---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.boxRealPower_not_countablyTightSpace
---
## Proof

Let $A = (0, \infty)^{\mathbb{N}}$ be the set of strictly positive real sequences. Every basic open box containing the zero sequence $0$ contains a point of $A$, so $0 \in \overline{A}$. However, for any countable subset $B = \{b^{(n)} : n \in \mathbb{N}\} \subseteq A$, the open box $\prod_{n \in \mathbb{N}} (-b^{(n)}_n, b^{(n)}_n)$ is an open neighbourhood of $0$ disjoint from $B$. Hence $0 \notin \overline{B}$, and the space does not have countable tightness. $\blacksquare$
