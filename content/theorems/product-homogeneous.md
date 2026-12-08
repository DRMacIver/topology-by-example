---
name: A product of homogeneous spaces is homogeneous
kind: transfer
operator: product
rule: all-implies
property: homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.prod_homogeneous
---
## Statement

If $X$ and $Y$ are [homogeneous](../properties/homogeneous.md), then $X \times Y$ is homogeneous.

## Proof

Given $(x_1, y_1)$ and $(x_2, y_2)$, the product of autohomeomorphisms mapping $x_1 \mapsto x_2$ and $y_1 \mapsto y_2$ maps $(x_1, y_1)$ to $(x_2, y_2)$. $\blacksquare$
