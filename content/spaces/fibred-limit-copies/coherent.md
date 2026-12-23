---
value: true
status: lean
lean: inferInstance
---
As $X$ is [T₁](t1.md), all its subsets are saturated. We show that $A\cap B$ is compact for all compact
$A,B\subseteq X$.

*The space $S$.* The two conditions in the [description of compact subsets](index.md) of $S$ pass to intersections. So the
intersection of two compact subsets of $S$ is compact.

*Case $p\notin A\cap B$.* By symmetry let $p\notin A$. The sets $S\times\{0,\dots,m\}$ are open in $X$ and increase with
$m$, so $A$ lies in one of them. For each $n\le m$ the sets $\{x:(x,n)\in A\}$ and $\{x:(x,n)\in B\}$ are compact, and so is
their intersection. So $A\cap B$ is a finite union of compact sets.

*Case $p\in A\cap B$.* Let $U$ be an open set containing $p$. Then $A\setminus U$ and $B\setminus U$ are compact sets
without $p$. By the first case $(A\cap B)\setminus U$ is compact. Since this holds for every open $U$ containing $p$, the
set $A\cap B$ is compact. $\blacksquare$
