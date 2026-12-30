---
name: 'Recognising a $G_\delta$ set over a submetacompact base'
kind: general
concerns:
  properties: [submetacompact, gdelta-space, gdelta-diagonal]
status: lean
lean: TopologyByExample.HalfLineBridges.over_base
---
## Statement

Let $f:Y\to X$ be continuous with $X$ [submetacompact](../properties/submetacompact.md).
Suppose $A\subseteq Y$ and each $x\in X$ has a neighbourhood $U$
such that $A\cap f^{-1}(U)$ is a $G_\delta$ set in $Y$.
Then $A$ is a $G_\delta$ set in $Y$.

## Proof

*Local descriptions.* If $V$ is open and contained in such a $U$,
then $A\cap f^{-1}(V)$ is also a $G_\delta$ set, by intersecting
$A\cap f^{-1}(U)$ with $f^{-1}(V)$.
Apply submetacompactness to the cover by the interiors of the $U$.
This gives open covers $\mathcal V_n$ refining that cover such that
each $x$ lies in just finitely many members of some $\mathcal V_n$.
For $V\in\mathcal V_n$, write
$$
A\cap f^{-1}(V)=\bigcap_{k\in\mathbb N} B_k(n,V)
$$
with $B_k(n,V)$ open in $Y$. We can take these sets decreasing in $k$
and contained in $f^{-1}(V)$ by taking finite intersections.

*Combining the descriptions.* We claim that
$$
A=\bigcap_{n,k\in\mathbb N}\ \bigcup_{V\in\mathcal V_n} B_k(n,V).
$$
For $y\in A$ and any $n$, choose $V\in\mathcal V_n$ containing $f(y)$.
Then $y$ lies in every $B_k(n,V)$.
For $y\notin A$, choose $n$ with only finitely many members $V$
of $\mathcal V_n$ containing $f(y)$. For each of these $V$ some
$B_k(n,V)$ misses $y$. Taking the largest of these indices excludes $y$
from all of them. The other members of $\mathcal V_n$ contribute
nothing over $f(y)$. This proves the equality and the right hand side
is a countable intersection of open sets. $\blacksquare$
