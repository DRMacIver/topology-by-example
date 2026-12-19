---
name: An open mapping test using one Polish image
kind: general
concerns:
  properties: [regular, second-countable, t2, baire, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.isOpenMap_of_nonmeagre_image
---
## Statement

Let $f:X\to Y$ be a continuous bijection from a
[regular space](../properties/regular.md) onto a second countable Hausdorff
[Baire space](../properties/baire.md). Suppose that for each $x,x'\in X$
there are self-homeomorphisms $e,d$ of $X,Y$ respectively with
$e(x)=x'$ and $fe=df$. If there is a continuous map $g:P\to X$ from a
[Polish space](../properties/polish.md) with $f(g(P))$ nonmeagre in $Y$,
then $f$ is open.

## Proof

Let $Q(A)$ be the union of all open sets $V$ with $V\setminus A$ meagre.
An open set differing from $A$ by a meagre set lies in $Q(A)$.
Thus $A\setminus Q(A)$ is meagre whenever $A$ has the Baire property.
Disjoint sets have disjoint quasi-interiors $Q(A)$ and $Q(B)$, since
otherwise a nonempty open intersection of two witnessing sets would be
meagre.

Put $H=fg$. For each member $B$ of a countable base of $P$ the image
$H(B)$ has the Baire property by the Lusin–Sierpiński theorem.
Choose $z\in P$ with $H(z)$ outside the union of the meagre sets
$H(B)\setminus Q(H(B))$. At $x=g(z)$ each open neighbourhood $U$ satisfies
$f(x)\in Q(f(U))$, by choosing $B$ with $z\in B\subseteq g^{-1}(U)$.
This holds at every $x'$ by pulling a neighbourhood back by $e$ and
transporting the conclusion by $d$.

Take a closed neighbourhood $C$ of $x$ inside $U$. The open set
$Q(f(\operatorname{int} C))$ contains $f(x)$ and misses
$Q(f(X\setminus C))$ by injectivity. In particular it misses
$f(X\setminus C)$, so by surjectivity lies in $f(C)\subseteq f(U)$. $\blacksquare$
