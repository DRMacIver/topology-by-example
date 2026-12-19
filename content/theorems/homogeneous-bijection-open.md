---
name: Open mapping for homogeneous continuous bijections
kind: general
concerns:
  properties: [polish, metrizable, baire]
status: lean
lean: TopologyByExample.isOpenMap_of_homogeneous_bijective
---
## Statement

Let $f\colon X\to Y$ be a continuous bijection from a
[Polish space](../properties/polish.md) onto a
[metrizable](../properties/metrizable.md) [Baire space](../properties/baire.md).
Suppose that for every $x,x'\in X$ there are homeomorphisms
$e\colon X\to X$ and $d\colon Y\to Y$ with $e(x)=x'$ and
$f\circ e=d\circ f$. Then $f$ is open.

## Proof

For $A\subseteq Y$ let $Q(A)$ be the union of all open $V$ such that
$V\setminus A$ is meagre. If $A$ has the Baire property, then
$A\setminus Q(A)$ is meagre. Indeed, an open set differing from $A$
by a meagre set is contained in $Q(A)$. Also, if $Q(A)$ and $Q(B)$
meet, then $A$ and $B$ meet. Otherwise the intersection of two
witnessing open neighbourhoods would be a nonempty meagre open set.

Assume $X$ is nonempty. The space $Y$ is separable as a continuous
image of $X$, hence second countable. For each open $U\subseteq X$,
the image $f(U)$ has the Baire property by the Lusin–Sierpiński theorem,
since $U$ is Polish. Let $\mathcal B$ be a countable base of $X$.
By the Baire property of the space $Y$, choose $f(a)$ outside
$$
\bigcup_{U\in\mathcal B}\bigl(f(U)\setminus Q(f(U))\bigr).
$$
Thus $f(a)\in Q(f(W))$ for every open neighbourhood $W$ of $a$,
since $Q$ is monotone. Every homeomorphism $d$ of $Y$ carries $Q(A)$
onto $Q(d(A))$, as it preserves open sets and meagre sets. Applying
the given homeomorphisms with $e(a)=x$ therefore gives
$f(x)\in Q(f(W))$ for every open neighbourhood $W$ of every $x$.

Now let $U$ be open in $X$ and $x\in U$. Choose a closed
neighbourhood $C$ of $x$ contained in $U$. Then $Q(f(\operatorname{int} C))$
is an open neighbourhood of $f(x)$. It is disjoint from $Q(f(X\setminus C))$
by injectivity and the intersection observation above. The latter set
contains $f(X\setminus C)$, so the former lies in $f(C)\subseteq f(U)$.
This proves openness. $\blacksquare$
