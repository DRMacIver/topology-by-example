---
name: A product is contractible iff both factors are
kind: transfer
operator: product
rule: iff-all
property: contractible
status: lean
lean: TopologyByExample.PolishSpaces.prod_contractible_iff
---
## Statement

The [product](../operators/product.md) $X \times Y$ is [contractible](../properties/contractible.md) if and only if both $X$ and $Y$ are contractible.

## Proof

Contractions on $X$ and $Y$ act coordinatewise to contract $X \times Y$, and projecting a contraction of $X \times Y$ onto each factor contracts $X$ and $Y$. $\blacksquare$
