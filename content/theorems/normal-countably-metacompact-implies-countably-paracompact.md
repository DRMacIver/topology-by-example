---
name: Normal countably metacompact spaces are countably paracompact
kind: implication
hypotheses: [normal, countably-metacompact]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact
---
## Statement

Every [normal](../properties/normal.md), [countably metacompact](../properties/countably-metacompact.md) space is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $(F_n)_{n \in \mathbb{N}}$ be a decreasing sequence of closed subsets of $X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$. By the [decreasing closed-set theorem for countably metacompact spaces](countably-metacompact-decreasing-closed-sets.md), there exist open sets $H_n \supseteq F_n$ ($n \in \mathbb{N}$) with $\bigcap_{n \in \mathbb{N}} H_n = \emptyset$.

For each $n$, applying normality to the disjoint closed sets $F_n$ and $X \setminus H_n$ yields an open set $G_n$ with $F_n \subseteq G_n$ and $\overline{G_n} \subseteq H_n$. Then $\bigcap_{n \in \mathbb{N}} \overline{G_n} \subseteq \bigcap_{n \in \mathbb{N}} H_n = \emptyset$. By the [closed-sequence criterion for countable paracompactness](countably-paracompact-closed-sequence-criterion.md), $X$ is countably paracompact. $\blacksquare$
