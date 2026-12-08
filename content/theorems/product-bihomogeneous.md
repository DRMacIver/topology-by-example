---
name: A product of bihomogeneous spaces is bihomogeneous
kind: transfer
operator: product
rule: all-implies
property: bihomogeneous
status: lean
lean: TopologyByExample.PolishSpaces.prod_bihomogeneous
---
## Statement

If $X$ and $Y$ are [bihomogeneous](../properties/bihomogeneous.md), then $X \times Y$ is bihomogeneous.

## Proof

Taking the product of autohomeomorphisms that swap $x_1, x_2$ and $y_1, y_2$ swaps $(x_1, y_1)$ and $(x_2, y_2)$. $\blacksquare$
