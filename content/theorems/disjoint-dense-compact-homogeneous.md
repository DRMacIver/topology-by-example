---
name: Disjoint dense sets in infinite compact homogeneous spaces
kind: general
concerns: {properties: [finite, compact, homogeneous]}
status: lean
lean: TopologyByExample.disjoint_dense_of_compact_homogeneous
---
## Statement

Every infinite [compact](../properties/compact.md)
[homogeneous](../properties/homogeneous.md) space $X$ has a family
$(A_c)_{c\in X}$ of pairwise disjoint dense subsets.

## Proof

For each $i=(x,y)\in X\times X$, choose a homeomorphism $e_i$ of $X$ onto
itself with $e_i(x)=y$. We colour some points of $X$, using $X$ itself as
the set of colours.

*Colouring finite sets.* For each colour $c$ and each finite
$F\subseteq X\times X$, we want a point $z$ such that all $e_i(z)$ for
$i\in F$ have colour $c$. There are $\kappa=|X|$ such pairs $(c,F)$.
Process them in a well-order of type the initial ordinal of cardinality
$\kappa$. At each stage fewer than $\kappa$ points have been coloured,
since each earlier stage coloured only finitely many. The inverse images
of the coloured set under the finitely many $e_i$ with $i\in F$ therefore
do not cover $X$. Choose $z$ outside their union and colour all $e_i(z)$,
$i\in F$, with colour $c$.

*Density.* For each $c$, let $A_c$ be the set of points of colour $c$.
The closed sets $e_i^{-1}(\overline{A_c})$, indexed by $i\in X\times X$,
have the finite intersection property by construction. By compactness
they contain a common point $x$. For every $y\in X$ we then have
$y=e_{(x,y)}(x)\in\overline{A_c}$. Thus each $A_c$ is dense.
$\blacksquare$
