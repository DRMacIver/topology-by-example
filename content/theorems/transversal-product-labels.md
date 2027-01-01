---
name: Distinct labels in one coordinate lift the full dichotomy in the other
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.FullAt.inducing_of_prod
---
## Statement

Suppose $f:Z\to X$ [induces the topology](transversal-row-lift.md)
of $Z$, and let $z\in Z$. Suppose a
[sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md)
$b_k$ of $Y$ converges to $y$.

If the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $(f(z),y)$ in $X\times Y$, it holds at $z$ in $Z$.

## Proof

Let $S_n$ be pairwise disjoint countably infinite rows converging
to $z$, and suppose every thinning admits a full transversal
converging to $z$.

*Labelling the points.* The set $D=\bigcup_n S_n$ is countable.
Choose an injection $e:D\to\mathbb N$ and put
$$
 g(w)=(f(w),b_{e(w)})\qquad(w\in D).
$$
The labels are all distinct, so $g$ is injective even on a fibre
of $f$.

For every $A\subseteq D$, the set $g[A]$ converges to $(f(z),y)$
if and only if $A$ converges to $z$. Indeed, suppose $A$ converges
to $z$. Given a basic neighbourhood $U\times V$ of $(f(z),y)$,
only finitely many $w\in A$ have $f(w)\notin U$. Only finitely
many indices $k$ have $b_k\notin V$, and each such index labels
at most one point of $D$. Thus $g[A]$ converges to the pair.

Conversely, suppose $g[A]$ converges to the pair. Any neighbourhood
of $z$ contains $f^{-1}(U)$ for some neighbourhood $U$ of $f(z)$.
The points of $A$ outside $f^{-1}(U)$ map injectively into the
finite set $g[A]\setminus(U\times Y)$. This proves convergence
to $z$.

*Applying the dichotomy.* The rows $g[S_n]$ are disjoint, countably
infinite and converge to the pair. Any thinning of them pulls back
to a thinning of the original rows. A converging full transversal
of the latter maps to a converging full transversal of the former.
Thus some set $B$ converges to the pair and contains all but finitely
many points of $g[S_n]$ for infinitely many $n$.

Take $A=\{w\in D:g(w)\in B\}$. Its image is contained in $B$,
so $A$ converges to $z$. Injectivity gives $S_n\setminus A$ finite
for each of the same indices. $\blacksquare$

## Overlapping rows in the first factor

Take $Z$ to be the [countable indiscrete product](../operators/indiscrete-countable-prod.md)
$X\times I_{\aleph_0}$ and $f$ its first projection. The full
dichotomy at $(x,y)$ now gives the full dichotomy at $(x,0)$ in
$Z$. By the [infinite fibre test](transversal-overlap-inducing.md)
this is precisely the [unrestricted full dichotomy](transversal-overlap.md)
at $x$ in $X$.
