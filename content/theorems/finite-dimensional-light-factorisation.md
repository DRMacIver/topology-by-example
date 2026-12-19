---
name: Light factorisation into finite-dimensional T₁ spaces
kind: general
concerns:
  properties: [compact, t2, t1, finite-dimensional, totally-disconnected]
status: lean
lean: TopologyByExample.MonotoneLight.factorization_of_dimension
---
## Statement

Let $A$ be [compact](../properties/compact.md) and [Hausdorff](../properties/t2.md),
and let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$T_1$](../properties/t1.md) space. Every continuous map $f:A\to X$ factors as
$A\xrightarrow{p}Y\xrightarrow{q}X$ with $Y$ compact Hausdorff, $p$ a
continuous surjection with connected fibres and $q$ continuous with
[totally disconnected](../properties/totally-disconnected.md) fibres.

## Proof

Fix a bound $n$ on the dimension of $X$. Consider the family of compact
connected subsets of $A$ on which $f$ is constant. Let $K$ belong to
its closure in the Vietoris topology. Then $K$ is connected. Otherwise
two disjoint open sets could cover $K$ and both meet it, conditions that
would persist in a whole Vietoris neighbourhood of $K$.

Every nonempty finite family of open sets meeting $f(K)$ has nonempty
intersection. Indeed, meeting all their inverse images is a Vietoris
neighbourhood condition on $K$, so some member of the family of
constant pieces meets all those inverse images. Its single image point
belongs to all the open sets.

Suppose $f(K)$ contains $n+2$ distinct points $x_i$. The sets
$U_i=X\setminus\{x_j:j\ne i\}$ form a finite open cover of $X$.
Shrink them to an open cover of multiplicity at most $n+1$. Each $x_i$
must still belong to the $i$th set, so the shrunken sets have a common
point. This contradicts the multiplicity bound. Hence $f(K)$ is finite,
and as a connected $T_1$ space has at most one point.

As in the [locally Hausdorff factorisation](locally-hausdorff-light-factorisation.md),
the closedness of the family of constant pieces gives a closed relation
of lying in the same component of a fibre. Its compact Hausdorff quotient
is the desired $Y$. The quotient map $p$ has connected fibres, and pulls
connected sets back to connected sets. A nonempty connected subset of a
fibre of $q$ therefore pulls back into one component of a fibre of $f$,
so has just one point. $\blacksquare$
