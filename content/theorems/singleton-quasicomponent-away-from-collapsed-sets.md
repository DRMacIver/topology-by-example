---
name: Singleton quasicomponents away from two collapsed sets
kind: general
concerns:
  properties: [zero-dimensional, t1, totally-separated, connected-quasicomponents]
status: lean
lean: TopologyByExample.Conj3ScatteredNormalZD.singleton_quasicomponent_collapseTwo
---
## Statement

Let $A,B$ be disjoint closed subsets of a
[zero-dimensional](../properties/zero-dimensional.md) [$T_1$](../properties/t1.md)
space $X$. Give $Y=(X\setminus(A\cup B))\sqcup\{p_A,p_B\}$ the final
topology of the map sending $A,B$ to the distinct points $p_A,p_B$
respectively and fixing all other points. Every $y\in X\setminus(A\cup B)$
has singleton [quasicomponent](../properties/connected-quasicomponents.md)
in $Y$.

## Proof

Each singleton in $Y$ has closed inverse image, either $A$, $B$ or
a singleton of $X$. Given any $z\ne y$ in $Y$, choose a
[clopen neighbourhood](clopen-away-from-two-collapsed-sets.md) of $y$
inside the open complement of $\{z\}$. This excludes $z$ from the
quasicomponent of $y$. $\blacksquare$
