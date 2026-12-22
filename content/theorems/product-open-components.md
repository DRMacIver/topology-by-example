---
name: Open components of a product of two nonempty spaces
kind: transfer
operator: product
rule: iff-all
property: open-components
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.LocalHomotopy.openComponents_prod_iff
---
## Statement

Let $X$ and $Y$ be nonempty. The product $X\times Y$ has
[open components](../properties/open-components.md) if and only if both
factors do.

## Proof

The connected component of $(x,y)$ is the product of the components
of $x$ and of $y$. Indeed, this product is connected, and each projection
maps connected sets to connected sets. Hence open components in the
factors give open components in the product.

Conversely, the preimage of the component of $(x,y)$ under
$t\mapsto(t,y)$ is the component of $x$, so openness passes to $X$.
Using $t\mapsto(x,t)$ gives the result for $Y$. $\blacksquare$
