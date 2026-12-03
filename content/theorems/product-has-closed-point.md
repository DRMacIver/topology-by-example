---
name: Products preserve having a closed point
kind: transfer
operator: product
rule: all-implies
property: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_prod
---
## Statement

If $X$ and $Y$ both [have a closed point](../properties/has-closed-point.md),
then so does their [product](../operators/product.md) $X \times Y$.

## Proof

If $\{x_0\} \subseteq X$ and $\{y_0\} \subseteq Y$ are closed, then
$\{(x_0, y_0)\} = \{x_0\} \times \{y_0\}$ is closed in $X \times Y$.
