---
name: A nonempty product is H-closed iff both factors are
kind: transfer
operator: product
rule: iff-all
property: h-closed
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.HClosedSpace.prod
status: lean
lean: TopologyByExample.HClosedSpace.prod_iff
---
## Statement

If $X$ and $Y$ are [H-closed](../properties/h-closed.md), then $X\times Y$ is H-closed.
If both factors are nonempty, the converse holds as well.

## Proof

*From the factors to the product.* The product is [Hausdorff](product-t2.md)
and [quasi-H-closed](product-quasi-h-closed.md), hence H-closed.

*From the product to the factors.* Nonemptiness allows both
[Hausdorffness](product-t2.md) and [quasi-H-closedness](product-quasi-h-closed.md)
to pass from the product to its factors. $\blacksquare$
