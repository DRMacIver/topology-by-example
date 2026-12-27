---
name: 'Cardinality of a weak product'
kind: general
concerns: {properties: [nondegenerate]}
status: lean
lean: TopologyByExample.WeakProduct.cardinality
---
## Statement

For $I$ infinite and each $X_i$ having at least two points,
the [weak product](weak-products-normality.md) about any centre
$b$ has cardinality
$$
  |\sigma_b|=\max\bigl(|I|,\sup_{i\in I}|X_i|\bigr).
$$

## Proof

Each $X_i$ embeds by varying just the $i$th entry. Choosing one
noncentral value per coordinate gives $|I|$ distinct tuples this way.
Conversely, a tuple is determined by the finite set of pairs
$(i,x_i)$ with $x_i\ne b_i$. The disjoint union of the factors has
cardinality at most the displayed maximum, and taking finite
subsets preserves this infinite bound. $\blacksquare$
