---
name: Each transversal dichotomy passes to a factor when the other factor is nonempty
kind: transfer
operator: product
conditions: [arg1.nonempty]
exchange: true
clauses:
  - [~result.full-transversal-dichotomy, arg2.full-transversal-dichotomy]
  - [~result.partial-transversal-dichotomy, arg2.partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.transversalDichotomies_of_prod_right
---
## Statement

The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
each pass from the [product](../operators/product.md) $X\times Y$
to either factor whenever the other factor is nonempty.

## Proof

Choose $x\in X$. The map $y\mapsto(x,y)$
[embeds $Y$ in the product](second-factor-embeds-in-product.md).
Both dichotomies pass to subspaces, by
[heredity of the full dichotomy](subspace-full-transversal.md)
and [heredity of the partial dichotomy](subspace-partial-transversal.md).
When $Y$ is nonempty, fix $y\in Y$ and use the
[embedding $x\mapsto(x,y)$](first-factor-embeds-in-product.md)
to obtain the same implications for $X$. $\blacksquare$
