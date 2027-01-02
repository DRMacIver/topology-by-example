---
name: 'Four cardinal characteristics equal to $\aleph_1$ below the bounding number'
kind: general
status: lean
lean: TopologyByExample.Alpha.RandomPrinciples.cardinals
---
## Statement

Assume the [four hypotheses on coded functions, the continuum,
the bounding number and null sets](transversal-directed-family.md).
Then
$$
 \mathfrak p=\mathfrak t=\mathfrak h=\mathfrak g=\aleph_1
 <\mathfrak b=\mathfrak c .
$$
Here $\mathfrak p$ is the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md),
$\mathfrak t$ the [tower number](../axioms/tower-number-aleph-one.md),
$\mathfrak h$ the [distributivity number](alpha-half-products-below-distributivity.md),
$\mathfrak g$ the [groupwise density number](transversal-groupwise-ideals.md)
and $\mathfrak b$ the [bounding number](bounding-dominating-splitting-numbers.md).

## Proof

Take the [family of ideals](transversal-directed-family.md) indexed
by a set of size $\aleph_1$. The infinite members of each ideal
form a groupwise dense family. These families have empty intersection,
so $\mathfrak g\le\aleph_1$.

Every groupwise dense family is dense open under almost inclusion.
Indeed it is closed under infinite almost subsets and
[contains a subset of each infinite set](transversal-groupwise-ideals.md).
An empty intersection is not dense, giving $\mathfrak h\le\mathfrak g$.

By [uncountability of the tower number](tower-number-uncountable.md),
[equality of the pseudo-intersection and tower numbers](pseudo-intersection-number-eq-tower-number.md)
and the [bound by distributivity](alpha-product-cardinal-bounds.md),
$$
 \aleph_1\le\mathfrak p=\mathfrak t\le\mathfrak h
 \le\mathfrak g\le\aleph_1 .
$$
Finally $\aleph_1<\mathfrak b\le\mathfrak c=\aleph_2$ gives
$\mathfrak b=\mathfrak c$. $\blacksquare$
