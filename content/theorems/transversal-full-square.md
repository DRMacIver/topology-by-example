---
name: The full transversal dichotomy on the square of a space
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.full_square_iff_unrestricted
---
## Statement

The square $X\times X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if $X$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md).

## Proof

*From $X$ to its square.* If $X$ is empty, there are no points to
test. Otherwise the unrestricted full dichotomy passes to the
square by the [product theorem for overlapping rows](transversal-product-overlap.md).
It holds there in particular for disjoint rows.

*From the square to $X$.* If $X$ has a
[convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md),
the [product criterion](transversal-full-product.md) gives the
unrestricted full dichotomy on $X$. If there is no such sequence,
there is no countably infinite set converging to any point of $X$.
An enumeration of such a set without repetitions would be a
convergent sequence of distinct points. Thus there are no rows
to test in this case. $\blacksquare$

## A compact example

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [compact space $Z$ with finite indistinguishability classes](transversal-compact-copies.md)
that fails the full dichotomy and whose
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) $X$
is Hausdorff and satisfies the full dichotomy. The quotient
[is compact](kolmogorov-quotient-compact.md).

The quotient map induces the topology of $Z$. If $X$ satisfied
the unrestricted full dichotomy, the full dichotomy would
[lift to $Z$](transversal-overlap-inducing.md). Thus the compact
Hausdorff space $X$ satisfies the full dichotomy and its square
fails it.

Let $S$ be the [convergent sequence with its limit](../spaces/opc-discrete-naturals/index.md).
By the [convergent sequence test](transversal-full-sequence.md),
$X\times S$ also fails the full dichotomy.

Both $X\times X$ and $X\times S$ satisfy the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
Indeed, the [quotient example](transversal-compact-copies.md) gives
[$\alpha_{1.5}$](../properties/alpha-1-5.md) on $X$, hence
[$\alpha_2$](alpha-1-5-implies-alpha-2.md). The space $S$
[has $\alpha_1$](transversal-full-sequence.md), hence
[$\alpha_2$](transversal-overlap.md) as well. Thus both have
[$\alpha_3$](alpha-2-implies-alpha-3.md). In particular $X$
[satisfies the partial dichotomy](alpha-3-implies-partial-transversal-dichotomy.md),
which [passes to the product with either factor](transversal-partial-product.md).
