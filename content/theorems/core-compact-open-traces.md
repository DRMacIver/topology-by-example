---
name: Core compactness from traces of open sets
kind: general
concerns: {properties: [core-compact]}
status: lean
lean: TopologyByExample.UltraHeights.core_of_reflects
---
## Statement

Let $X$ be a subspace of a [core-compact](../properties/core-compact.md)
space $Y$. Suppose that for any two open subsets $U,V$ of $Y$,
the inclusion $U\cap X\subseteq V\cap X$ implies $U\subseteq V$.
Then $X$ is core-compact.

## Proof

Given $x\in U\cap X$ with $U$ open in $Y$, choose an open $W$
in $Y$ with $x\in W\ll U$. Express the members of an open cover
of $U\cap X$ as traces of open subsets of $Y$. The union of those
open sets contains $U$ by hypothesis. Finitely many cover $W$,
so the corresponding traces cover $W\cap X$. Thus
$W\cap X\ll U\cap X$. $\blacksquare$
