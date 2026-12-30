---
name: 'A discrete sequence of sets whose open expansions always have a common point rules out countable metacompactness'
kind: general
concerns: {properties: [countably-metacompact, countably-paracompact, normal]}
status: lean
lean: TopologyByExample.Independence.InseparableSequence.not_countablyMetacompact
---
## Statement

Let $(D_n)_{n\in\mathbb N}$ be a sequence of pairwise disjoint subsets
of a space $X$ such that $\bigcup_{n\in I}D_n$ is closed for every
$I\subseteq\mathbb N$. Suppose that $\bigcap_n U_n\ne\varnothing$
whenever the sets $U_n\supseteq D_n$ are open. Then $X$ is not
[countably metacompact](../properties/countably-metacompact.md).

## Proof

The tails $F_n=\bigcup_{m\ge n}D_m$ are decreasing closed sets, and
they have empty intersection because the $D_m$ are pairwise disjoint.
If $X$ were countably metacompact, there would be
[open sets $U_n\supseteq F_n$ with empty intersection](countably-metacompact-decreasing-closed-sets.md).
Since $D_n\subseteq F_n\subseteq U_n$, this contradicts the assumption. $\blacksquare$
