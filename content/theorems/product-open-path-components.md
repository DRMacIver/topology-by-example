---
name: Open path components in a nonempty product
kind: transfer
operator: product
rule: iff-all
property: open-path-components
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.EulerComponents.paths_product_iff
---
## Statement

For nonempty spaces $X$ and $Y$, the [product](../operators/product.md)
$X\times Y$ has [open path components](../properties/open-path-components.md)
if and only if both factors do.

## Proof

The path component of $(x,y)$ is the product of the path components
of $x$ and $y$, since a path in a product is a pair of paths. If the
factors have open path components, these products are open. Conversely
the inverse image of this component under $u\mapsto (u,y)$ is the path
component of $x$, and similarly for $y$. $\blacksquare$
