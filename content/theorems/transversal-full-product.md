---
name: When a product satisfies the full transversal dichotomy
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.full_prod_iff
---
## Statement

Let $X$ and $Y$ be nonempty spaces. The product $X\times Y$
satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if all the following conditions hold.

* Both $X$ and $Y$ satisfy the full transversal dichotomy.
* If $Y$ has a [convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md),
  then $X$ satisfies the [unrestricted full dichotomy](transversal-overlap.md),
  which allows the rows to overlap.
* If $X$ has a convergent sequence of distinct points, then $Y$
  satisfies the unrestricted full dichotomy.

## Proof

*From the factor conditions to the product.* If both spaces have
convergent sequences of distinct points, the last two conditions
give the unrestricted full dichotomy in both factors. It
[holds in their product](transversal-product-overlap.md), so it
holds in particular for disjoint rows.

If $Y$ has no such sequence, the dichotomy in $X$ alone
[gives the dichotomy in the product](transversal-product-no-sequence.md).
If $X$ has no such sequence, apply that theorem to $Y\times X$
and use the homeomorphism $(y,x)\mapsto(x,y)$.

*From the product to the factor conditions.* By nonemptiness fix
$x_0\in X$ and $y_0\in Y$. The slices $X\times\{y_0\}$ and
$\{x_0\}\times Y$ give copies of both factors in the product.
The full dichotomy [passes to subspaces](subspace-full-transversal.md).

Suppose distinct points $b_k$ converge to $y$ in $Y$. For each
$x\in X$, the full dichotomy at $(x,y)$ gives the unrestricted
full dichotomy at $x$ by [using the $b_k$ as labels](transversal-product-labels.md).
The homeomorphism exchanging coordinates gives the same argument
for $Y$ whenever $X$ has such a sequence. $\blacksquare$
