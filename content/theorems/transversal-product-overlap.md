---
name: Products and the full dichotomy for overlapping rows
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.unrestrictedFull_prod_iff
---
## Statement

For nonempty $X$ and $Y$, the product $X\times Y$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md) if and only if
both factors do.

## Proof

*From the factors to the product.* Fix $(x,y)$ and let $S_n$ be
countably infinite rows converging to this pair. Suppose every
thinning admits a set converging to the pair and meeting every
thinned row. We seek one set converging in the product that
contains all but finitely many points of each of infinitely many
original rows.

On the set $X\times Y$ consider also the two topologies induced
by the coordinate projections. In the topology induced by the first
projection a neighbourhood base at $(x,y)$ consists of the sets
$U\times Y$ for $U$ a neighbourhood of $x$. For the second projection
use the sets $X\times V$ for $V$ a neighbourhood of $y$. Both
topologies are coarser than the product topology. Thus the rows
and the sets meeting the thinned rows still converge in both.
Each topology satisfies the unrestricted full dichotomy by
[passage to induced topologies](transversal-overlap-inducing.md).

Apply the dichotomy for the first projection. It gives an infinite
set $I\subseteq\mathbb N$ and a set $A\subseteq X\times Y$ with
$A\setminus(U\times Y)$ finite for every neighbourhood $U$ of $x$
and $S_n\setminus A$ finite for $n\in I$.

Keep only the rows indexed by $I$, in increasing order. Any thinning
of these rows extends to a thinning of the original family by keeping
the omitted rows unchanged. A converging set meeting all rows of the
extension meets all rows of the given thinning.

Apply the dichotomy for the second projection to the retained rows.
It gives an infinite $J\subseteq I$ and a set $B$ with
$B\setminus(X\times V)$ finite for every neighbourhood $V$ of $y$
and $S_n\setminus B$ finite for $n\in J$. Now $A\cap B$ converges
in the product, since
$$
 (A\cap B)\setminus(U\times V)
 \subseteq (A\setminus(U\times Y))\cup(B\setminus(X\times V)).
$$
For $n\in J$ the set $S_n\setminus(A\cap B)$ is a union of two
finite sets.

*From the product to the factors.* By nonemptiness choose $x_0\in X$
and $y_0\in Y$. The maps $x\mapsto(x,y_0)$ and $y\mapsto(x_0,y)$
are embeddings, so each induces the topology of its domain. Again
apply passage to induced topologies. $\blacksquare$
