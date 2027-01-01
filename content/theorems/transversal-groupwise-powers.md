---
name: 'The full transversal dichotomy on powers and the groupwise density number'
kind: general
concerns:
  properties: [full-transversal-dichotomy, indiscrete]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.full_power_iff_of_groupwise
---
## Statement

Let $X$ be a space and $I$ a set with $|I|\ge 2$. Suppose that
if $|I|<\mathfrak b$ and $X$ fails
[cofinite capture on every row](transversal-all-rows.md), then
$|I|<\mathfrak g$. Here $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md)
and $\mathfrak g$ the [groupwise density number](transversal-groupwise-ideals.md).

The power $X^I$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if both conditions hold.

* $X$ satisfies the [unrestricted full dichotomy](transversal-overlap.md).
* If $X$ is [not indiscrete](../properties/indiscrete.md), then
  $|I|<\mathfrak b$.

## Proof

If $X$ is empty, so is $X^I$. Both dichotomies hold vacuously and
$X$ is indiscrete. Otherwise $X^I$ contains a constant point.

*From $X$ to the power.* For indiscrete $X$ every set converges
to every point, so every factor has cofinite capture on every row.
For non-indiscrete $X$ the second condition gives $|I|<\mathfrak b$.
If $X$ fails cofinite capture on every row, the hypothesis then
gives $|I|<\mathfrak g$. Thus in all cases fewer than $\mathfrak b$
factors are non-indiscrete and fewer than $\mathfrak g$ fail
cofinite capture on every row. The
[unrestricted product criterion](transversal-groupwise-overlap.md)
gives the unrestricted dichotomy on the power, hence the full
dichotomy for disjoint rows.

*From the power to $X$.* The
[labelling argument at each constant point](transversal-groupwise-constant.md)
gives the unrestricted dichotomy at the corresponding point of
$X$. For non-indiscrete $X$ the
[large product theorem](transversal-grid-product.md) forces
$|I|<\mathfrak b$. $\blacksquare$

## Two forms of the criterion

In particular, whenever $2\le |I|<\min\{\mathfrak b,\mathfrak g\}$,
the full dichotomy on $X^I$ is equivalent to the unrestricted full
dichotomy on $X$. Both cardinal conditions are then automatic.

Under the original cardinal hypothesis the same two conditions in
the statement characterise the unrestricted full dichotomy on $X^I$
for any nonempty $I$. The sufficiency proof already gives this.
Conversely, fix a coordinate of $I$. The diagonal map is an embedding
with inverse on its image given by that projection. The unrestricted
dichotomy [passes to this copy of $X$](transversal-overlap-inducing.md).
The same large product obstruction gives the bound when $X$ is
non-indiscrete. $\blacksquare$

## A case below the bounding number

The [construction from directed families of sets](transversal-directed-threshold.md)
and the [model giving the required ideals](transversal-directed-family.md)
give a [sharp example at $\aleph_1$](transversal-directed-example.md).
The [calculation of the cardinals](transversal-directed-cardinals.md)
places $\aleph_1$ strictly below $\mathfrak b$ in this example.
