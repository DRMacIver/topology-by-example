---
value: true
status: lean
lean: TopologyByExample.PixleyRoyLine.countable_of_pairwiseDisjoint
---
Let $\mathcal B$ be a countable base of $\mathbb R$, and let $\mathcal S$ be a family of pairwise disjoint nonempty open
sets. Let $S\in\mathcal S$. There are a point $F_S\in S$ and an open set $V\supseteq F_S$ with $[F_S,V]\subseteq S$. By covering the
points of $F_S$ we find a finite union $V_S$ of elements of $\mathcal B$ with $F_S\subseteq V_S\subseteq V$. Then
$[F_S,V_S]\subseteq S$.

If $V_S=V_{S'}$, then $F_S\cup F_{S'}$ belongs to both $[F_S,V_S]$ and $[F_{S'},V_{S'}]$, so $S\cap S'\neq\emptyset$
and $S=S'$. Hence $S\mapsto V_S$ is injective. There are only countably many finite unions of elements of
$\mathcal B$, so $\mathcal S$ is countable. $\blacksquare$
