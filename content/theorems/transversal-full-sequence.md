---
name: 'Testing the full dichotomy by a product with a convergent sequence'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence, alpha-1, alpha-2]
  operators: [product, one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.full_prod_iff_of_one_sequence
---
## Statement

Let $Y$ have [$\alpha_1$](../properties/alpha-1.md) and contain a
[convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).
Then $X\times Y$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if $X$ satisfies the
[unrestricted full dichotomy](transversal-overlap.md).

## Proof

*From $X$ to the product.* If $X$ is empty, there are no points
to test in the product. Otherwise both factors are nonempty,
since $Y$ contains the given sequence. The property $\alpha_1$
gives the unrestricted full dichotomy in $Y$, since it gives a
converging set containing all but finitely many points of every
row. Thus both factors satisfy the unrestricted full dichotomy.
The [product theorem for overlapping rows](transversal-product-overlap.md)
gives it on $X\times Y$, and the full dichotomy follows by taking
disjoint rows.

*From the product to $X$.* Fix distinct $b_n$ converging to $y$ in
$Y$. At each $x\in X$ use the $b_n$ to
[label the occurrences of points](transversal-product-labels.md).
The full dichotomy at $(x,y)$ then gives the unrestricted full
dichotomy at $x$. $\blacksquare$

## A countable compact test space

Take the [convergent sequence with its limit](../spaces/opc-discrete-naturals/index.md)
$S=\mathbb N\cup\{\infty\}$. The natural numbers are isolated
and the sets $\{\infty\}\cup\{n:n\ge m\}$ for $m\in\mathbb N$
form a neighbourhood base at $\infty$. Every open cover has a
member containing $\infty$, leaving only finitely many points
to cover. Thus $S$ is compact. Each singleton $\{n\}$ is open
and closed, so $S$ is Hausdorff. It is also first countable,
so it [has $\alpha_1$](first-countable-implies-alpha-1.md), and
the distinct points $n$ converge to $\infty$.

Consequently $X\times S$ satisfies the full dichotomy exactly when
$X$ satisfies the unrestricted full dichotomy. If $X$ has
[$\alpha_2$](../properties/alpha-2.md), this is
[equivalent to $\alpha_1$ on $X$](transversal-overlap.md).
