---
name: 'Removing factors with cofinite capture on every row from a full transversal test'
kind: general
concerns:
  properties: [full-transversal-dichotomy, indiscrete, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.full_pi_iff_of_allRowsOn
---
## Statement

Let $X=\prod_{i\in I}X_i$ be nonempty. Choose $H\subseteq I$
such that every $X_i$ with $i\in H$ has
[cofinite capture on every row](transversal-all-rows.md).
Write
$$
 Y=\prod_{i\notin H}X_i,\qquad Z=\prod_{i\in H}X_i.
$$
The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds on $X$ if and only if all three conditions hold.

* Fewer than $\mathfrak b$ factors of the original product are
  [non-indiscrete](../properties/indiscrete.md), where $\mathfrak b$
  is the [bounding number](bounding-dominating-splitting-numbers.md).
* $Y$ satisfies the full transversal dichotomy.
* If $Z$ has a [convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md),
  then $Y$ satisfies the [unrestricted full dichotomy](transversal-overlap.md).

## Proof

*From the three conditions to the product.* Regrouping the
coordinates gives $X\cong Y\times Z$. Both factors are nonempty
by restricting a point of $X$. The bound applies in particular
to $Z$, so the [product criterion for cofinite capture on every row](transversal-all-rows-product.md)
gives that property on $Z$. Thus $Z$ satisfies the unrestricted
full dichotomy and in particular the ordinary one. The two
conditions on $Y$ now supply the rest of the
[binary product criterion](transversal-full-product.md).

*From the product to the three conditions.* The
[large product theorem](transversal-grid-product.md) gives the
bound on the whole product. Apply the binary product criterion to
$Y\times Z$ to obtain both requirements on $Y$. $\blacksquare$

## The unrestricted test

The unrestricted full dichotomy holds on $X$ if and only if the
same bound holds and $Y$ satisfies the unrestricted dichotomy.
The bound again gives the unrestricted dichotomy on $Z$, so this
follows in one direction by the
[binary product theorem for overlapping rows](transversal-product-overlap.md).
The converse follows from the same theorem and the large product
obstruction. The corresponding
[criteria at a point](transversal-groupwise-omit-point.md) use
proper neighbourhoods at the specified coordinates. $\blacksquare$
