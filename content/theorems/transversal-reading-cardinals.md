---
name: 'Seven cardinal values from a small splitting number and a large bounding number'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.common_values
---
## Statement

Suppose $\mathfrak s=\aleph_1$, $\aleph_1<\mathfrak b$ and
$\mathfrak c=\aleph_2$. Then
$$
 \mathfrak p=\mathfrak t=\mathfrak h=\mathfrak s=\aleph_1,
 \qquad
 \mathfrak b=\mathfrak d=\mathfrak c=\aleph_2 .
$$
Here $\mathfrak p$ is the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md),
$\mathfrak t$ the [tower number](../axioms/tower-number-aleph-one.md),
$\mathfrak h$ the [distributivity number](alpha-half-products-below-distributivity.md),
and $\mathfrak s,\mathfrak b,\mathfrak d,\mathfrak c$ are the
[splitting number, bounding number, dominating number and continuum](bounding-dominating-splitting-numbers.md).

## Proof

*The lower four values.* For each $B$ in a splitting family of
size $\mathfrak s$ put
$$
 \mathcal D_B=\{A\subseteq\mathbb N\mid A\text{ is infinite and }
     (A\cap B\text{ is finite or }A\setminus B\text{ is finite})\}.
$$
This is dense open under almost inclusion. It is closed under
infinite almost subsets, and every infinite set has an infinite
subset on one side of $B$. The families $\mathcal D_B$ have empty
intersection since every infinite set is split. This proves
$\mathfrak h\le\mathfrak s$.

By [uncountability of the tower number](tower-number-uncountable.md),
[the equality $\mathfrak p=\mathfrak t$](pseudo-intersection-number-eq-tower-number.md)
and [the bound by distributivity](alpha-product-cardinal-bounds.md),
$$
 \aleph_1\le\mathfrak p=\mathfrak t\le\mathfrak h\le\mathfrak s
 =\aleph_1 .
$$

*The upper three values.* The
[bounds on the dominating number](bounding-dominating-splitting-numbers.md)
give $\aleph_1<\mathfrak b\le\mathfrak d\le\mathfrak c=\aleph_2$.
As $\aleph_2$ is the next cardinal after $\aleph_1$, the three
values coincide. $\blacksquare$
