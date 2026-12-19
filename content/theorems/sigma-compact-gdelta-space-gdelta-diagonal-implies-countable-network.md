---
name: Countable networks in σ-compact $G_\delta$ spaces with a $G_\delta$ diagonal
kind: implication
hypotheses: [gdelta-space, gdelta-diagonal, sigma-compact]
conclusion: countable-network
status: lean
lean: TopologyByExample.GDeltaSpace.network_of_sigmaCompact_diagonal
---
## Statement

A [σ-compact](../properties/sigma-compact.md)
[$G_\delta$ space](../properties/gdelta-space.md) with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has a
[countable network](../properties/countable-network.md).

## Proof

Write the diagonal as $\bigcap_n D_n$ with each $D_n$ open. For each
$n$ cover $X$ by open sets $U$ with $U\times U\subseteq D_n$. Take a
countable subcover by Lindelöfness, and write each of its members as a
countable union of closed sets. Together these closed sets separate
ordered pairs. Indeed, for $x\ne y$ take $n$ with $(x,y)\notin D_n$.
Choose a member $U$ of the subcover containing $x$. It misses $y$,
as does any closed piece of $U$ containing $x$.

Write $X=\bigcup_m K_m$ with each $K_m$ compact. Intersect each $K_m$
with all finite intersections of the closed sets above, including the
empty intersection. For $x\in O$ with $O$ open choose $m$ with $x\in K_m$.
The complements of the closed sets containing $x$ cover $K_m\setminus O$.
Finitely many suffice by compactness. Intersecting the corresponding
closed sets with $K_m$ gives a network member containing $x$ inside $O$. $\blacksquare$
