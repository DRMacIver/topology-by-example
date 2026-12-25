---
name: Countable-sets-closed σ-relatively compact spaces are discrete
kind: implication
hypotheses: [countable-sets-closed, sigma-relatively-compact]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_countableSetsClosed_of_sigmaRelative
---
## Statement

Every space in which [all countable subsets are closed](../properties/countable-sets-closed.md) and that is [$\sigma$-relatively compact](../properties/sigma-relatively-compact.md) is [discrete](../properties/discrete.md).

## Proof

Write $X = \bigcup_{n=0}^\infty s_n$ where each $s_n$ is covered by finitely many members of every open cover of $X$. Each $s_n$ must be finite: if it contained a countably infinite subset $S = \{g_k : k \in \mathbb{N}\}$ with pairwise distinct $g_k$, then $S$ and every $S \setminus \{g_k\}$ would be countable and hence closed, so $\{X \setminus S\} \cup \{X \setminus (S \setminus \{g_k\}) : k \in \mathbb{N}\}$ would be an open cover of $X$ with no finite subfamily covering $s_n$ (since $S \subseteq s_n$). Thus $X$ is countable, so for every $x \in X$ the complement $X \setminus \{x\}$ is countable and therefore closed, making every singleton open. $\blacksquare$
