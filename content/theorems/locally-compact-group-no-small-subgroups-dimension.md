---
name: Locally compact Hausdorff groups without small subgroups have finite dimension
kind: general
status: lean
lean: TopologyByExample.LocalGroup.NoSmallPowers.finiteDimensional_group
concerns:
  properties: [locally-compact, t2, admits-topological-group-structure, finite-dimensional]
---
## Statement

Let $G$ be a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group. If some neighbourhood
of $1$ contains no nontrivial subgroup, then $G$ is
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

We map a compact neighbourhood $X$ of $1$ to a fixed finite cube, using
finitely many translates of a real function. Varying only the function
will make the connected components of the fibres arbitrarily small.

*Power sets.* Take a symmetric identity neighbourhood $U$ containing no
nontrivial subgroup. Only $1$ can have all its nonnegative powers in
that neighbourhood, since symmetry gives the negative powers too.
Choose a compact neighbourhood $S$ of $1$ with $K=S(S^2)^{-1}\subseteq U$,
using continuity of $(a,b,c)\mapsto a(bc)^{-1}$. Put
$R=\operatorname{int} S$ and take a compact identity neighbourhood
$B\subseteq R$. Then $R(B^2)^{-1}\subseteq K$.

Write $P_r(A)=\{q:q^j\in A\text{ for }0\le j\le r\}$.
The closed sets $P_r(K)$ for $r\ge 1$ decrease inside $K$ and intersect
in $\{1\}$. They eventually lie in any given identity neighbourhood.
Thus $P_r(\operatorname{int} K)$ form a countable open base at $1$,
and translations give first countability throughout $G$.

By [linear control of products](locally-compact-group-power-products.md)
there are a symmetric compact neighbourhood $V\subseteq K$ of $1$
and a positive integer $J$ such that
$$
Q_n=P_{Jn}(V),\qquad Q_n^n\subseteq B.
$$
Choose $d\ge 1$ with $P_d(K)\subseteq\operatorname{int} V$.

*Fibre components.* Choose the finite set $T$ of
[translates detecting escape](locally-compact-group-sampled-trapping.md)
for $X,B,R,K$ and $m=dJ$. For each $n>0$ take the corresponding
function $\Phi_n$ for $Q_n$ and form the map
$$
f_n:X\to\mathbb R^T,\qquad f_n(x)_t=\Phi_n(tx).
$$
If $f_n(x)=f_n(y)$ and $q=x^{-1}y\in Q_n$, then $q\in P_{dJn}(K)$.
Thus for every $0\le j\le Jn$ we have
$q^j\in P_d(K)\subseteq\operatorname{int}V$, so
$q\in P_{Jn}(\operatorname{int}V)$. Consequently, within the fibre
through $x$, the closed set $xQ_n$ has the same trace as the open set
$xP_{Jn}(\operatorname{int}V)$. It contains the whole component of $x$.

*Dimension.* For any finite open cover of $X$ there is a neighbourhood
$W$ of $1$ such that for each $x\in X$, the set $xW\cap X$ lies in a
cover member. Indeed, represent the members by open sets in $G$.
For each $x$ choose neighbourhoods of $x$ and $1$ whose product lies
in one such open set. Take a finite subcover of $X$ by the first
neighbourhoods and intersect the corresponding second ones.

For sufficiently large $n$, $Q_n\subseteq P_{Jn}(K)\subseteq W$.
Rescale the real coordinates of $f_n$ injectively and continuously
into $[0,1]$. The target $[0,1]^T$ has finite covering dimension by
[finite products](product-compact-finite-dimensional.md) and the
[dimension bound for the interval](../spaces/unit-interval/dim-at-most-one.md).
The [dimension bound for small fibre components](small-fibres-dimension-bound.md)
now gives finite dimension of $X$, hence
[of the whole group](locally-compact-group-neighbourhood-dimension.md).
$\blacksquare$
