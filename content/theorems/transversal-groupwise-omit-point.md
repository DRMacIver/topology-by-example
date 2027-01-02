---
name: 'Which coordinates can be omitted from a full transversal test at a point'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.fullAt_pi_iff_of_allRowsOn
---
## Statement

Fix $x\in X=\prod_{i\in I}X_i$. Choose any $H\subseteq I$
such that [cofinite capture on every row](transversal-all-rows.md)
holds at $x_i$ for all $i\in H$. Write
$$
 Y=\prod_{i\notin H}X_i,\qquad Z=\prod_{i\in H}X_i
$$
and let $y,z$ be the restrictions of $x$ to these products.
Let $R(x)$ consist of the $i\in I$ for which $x_i$ has a
neighbourhood different from $X_i$.

The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$ if and only if all the following hold.

* $|R(x)|<\mathfrak b$, the [bounding number](bounding-dominating-splitting-numbers.md).
* The full transversal dichotomy holds at $y$ in $Y$.
* If a sequence of distinct points of $Z$ converges to $z$, the
  [unrestricted full dichotomy](transversal-overlap.md) holds at $y$.

## Proof

*From the three conditions to $x$.* Identify $X$ with $Y\times Z$
by grouping coordinates. The [local product criterion for cofinite capture on every row](transversal-groupwise-all-rows.md)
applies at $z$ because the indices in $H$ with proper neighbourhoods
form a subset of $R(x)$. Hence the unrestricted dichotomy holds at $z$.

If distinct points converge to $z$, we now have the unrestricted
dichotomy at both $y$ and $z$. The
[unrestricted product criterion at a point](transversal-groupwise-point.md)
applies to the two factors, since both counts are finite. It gives
the unrestricted dichotomy at $x$. If no sequence of distinct points
converges to $z$, the [second alternative at a product point](transversal-groupwise-point-full.md)
applies to $Y\times Z$, using the full dichotomy at $y$.

*From $x$ to the three conditions.* The
[local obstruction](transversal-groupwise-obstruction.md) gives the
bound. The [subspace argument](subspace-full-transversal.md) on
$Y\times\{z\}$ gives the full dichotomy at $y$. If distinct points
converge to $z$, they [supply labels](transversal-product-labels.md)
giving the unrestricted dichotomy at $y$. $\blacksquare$

## The unrestricted test

The unrestricted full dichotomy holds at $x$ exactly when
$|R(x)|<\mathfrak b$ and it holds at $y$. Indeed, the bound gives
the unrestricted dichotomy at $z$ as above, so the binary product
criterion applies. Conversely, the local obstruction forces the
bound and [restriction to the copy of $Y$](transversal-groupwise-point.md)
gives the unrestricted dichotomy at $y$. $\blacksquare$
