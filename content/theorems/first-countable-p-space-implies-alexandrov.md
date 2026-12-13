---
name: Every first-countable P-space is Alexandrov
kind: implication
hypotheses: [first-countable, p-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.firstCountable_pSpace_alexandrovDiscrete
---
## Statement

Every [first-countable](../properties/first-countable.md) [P-space](../properties/p-space.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let $\mathcal{S}$ be any family of open subsets of $X$, and let $x \in \bigcap \mathcal{S}$. By first-countability, $x$ has a countable neighbourhood basis $\{U_n : n \in \mathbb{N}\}$, and for each $n$ there is an open set $V_n$ with $x \in V_n \subseteq U_n$. Because $X$ is a P-space, the countable intersection $V = \bigcap_{n \in \mathbb{N}} V_n$ is an open neighbourhood of $x$. Every $W \in \mathcal{S}$ contains some $U_n \supseteq V_n \supseteq V$, so $V \subseteq \bigcap \mathcal{S}$. Thus $\bigcap \mathcal{S}$ is open. $\blacksquare$
