---
name: A product of punctiform spaces is punctiform
kind: transfer
operator: product
rule: all-implies
property: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.prod_punctiform
---
## Statement

If $X$ and $Y$ are [punctiform](../properties/punctiform.md), then $X \times Y$ is punctiform.

## Proof

The projections of any compact connected subset of $X \times Y$ onto $X$ and $Y$ are compact and connected, hence singletons. $\blacksquare$
