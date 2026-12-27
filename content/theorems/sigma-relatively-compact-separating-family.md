---
name: A network from relative compactness and a separating family
kind: general
concerns: {properties: [sigma-relatively-compact, countable-network]}
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.exists_network
---
## Statement

Let $X$ be [σ-relatively compact](../properties/sigma-relatively-compact.md). Suppose a family $\mathcal S$ of subsets of $X$
has the property that for any $x\ne y$ some $V\in\mathcal S$ contains
$x$ with $y\notin\overline V$. There is a countable family $\mathcal A$
such that the sets
$$
A\cap\bigcap\mathcal F,\qquad A\in\mathcal A,\quad
\mathcal F\subseteq\mathcal S\text{ finite},
$$
form a network. The empty intersection means $X$.

## Proof

Take a countable cover $\mathcal A$ by relatively compact sets.
Given a point $x$ of an open set $U$, fix $A\in\mathcal A$ containing $x$.
The set $U$ together with the complements of $\overline V$ for
$x\in V\in\mathcal S$ covers $X$. Finitely many of these sets cover $A$.
Take $\mathcal F$ to consist of the finitely many $V$ used. Then
$x\in A\cap\bigcap\mathcal F\subseteq U$. $\blacksquare$
