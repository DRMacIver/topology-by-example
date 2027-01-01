---
name: 'The full transversal dichotomy at a product point with one possible exceptional coordinate'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.fullAt_pi_iff_of_groupwise
---
## Statement

Let $x\in X=\prod_{i\in I}X_i$. Write $R(x)$ for the set of $i$
where $x_i$ has a neighbourhood different from $X_i$, and $J(x)$
for the set where [cofinite capture on every row](transversal-all-rows.md)
fails at $x_i$. Suppose
$$
 |R(x)|<\mathfrak b\quad\Longrightarrow\quad |J(x)|<\mathfrak g,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md)
and $\mathfrak g$ the [groupwise density number](transversal-groupwise-ideals.md).

The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$ if and only if at least one of the following holds.

1. The [unrestricted full dichotomy](transversal-overlap.md) holds
   at every $x_i$ and $|R(x)|<\mathfrak b$.
2. For some $i$ the full transversal dichotomy holds at $x_i$ and
   no sequence of distinct points of $\prod_{j\ne i}X_j$ converges
   to $(x_j)_{j\ne i}$.

## Proof

*From either condition to the product.* The first condition gives
the [unrestricted dichotomy at $x$](transversal-groupwise-point.md),
which covers disjoint rows.

In the second case put $Y=\prod_{j\ne i}X_j$ and $y=(x_j)_{j\ne i}$.
Give $Y$ a new topology by isolating every point except $y$ and
declaring the open sets containing $y$ to be its original
neighbourhoods. Neighbourhoods are closed under enlargement and
finite intersection, so this defines a topology. No sequence of
distinct points converges anywhere in it. At $y$ this follows from
the hypothesis, and elsewhere a converging sequence is eventually
constant.

The [product theorem without converging labels](transversal-product-no-sequence.md)
gives the full dichotomy at $(x_i,y)$ in the modified product.
Its neighbourhoods there are unchanged, so the same sets converge
there in the original product. This proves the second case.

*From the product to the alternatives.* The
[obstruction at $x$](transversal-groupwise-obstruction.md) gives
$|R(x)|<\mathfrak b$. If the unrestricted dichotomy fails at some
$x_i$, write $X$ as $X_i\times Y$ as above. Apply the
[subspace argument](subspace-full-transversal.md) to
$X_i\times\{y\}$ to obtain the full dichotomy at $x_i$. A sequence of distinct points converging
to $y$ would [supply labels](transversal-product-labels.md) and
force the unrestricted dichotomy at $x_i$. This proves the second
alternative whenever the first fails. $\blacksquare$

## Without a cardinal hypothesis

There is also an [unconditional alternative](transversal-fixed-point-exception.md).
Its first clause tests the unrestricted property at the whole tuple.
