---
name: Pointed contractions on products
kind: transfer
operator: product
rule: iff-all
property: pointed-contractions
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.PointedContractions.prod
status: lean
lean: TopologyByExample.PointedContractions.prod_iff
---
## Statement

For nonempty $X$ and $Y$, the [product](../operators/product.md)
$X \times Y$ admits
[pointed contractions at every point](../properties/pointed-contractions.md)
if and only if both $X$ and $Y$ do.

## Proof

Contractions of $X$ and $Y$ fixing $x$ and $y$ respectively give
a contraction of $X \times Y$ fixing $(x,y)$ by applying them in
the two coordinates at the same time. Conversely, choose $y \in Y$.
The section $x \mapsto (x,y)$ and the first projection exhibit $X$
as a [retract](pointed-contraction-retract.md) of the product, so
pointed contractions descend to $X$. The other projection gives
the same conclusion for $Y$. $\blacksquare$
