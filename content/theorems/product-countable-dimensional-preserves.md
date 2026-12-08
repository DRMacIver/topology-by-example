---
name: A product of countable-dimensional spaces is countable-dimensional
kind: transfer
operator: product
rule: all-implies
property: countable-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.prod_countableDimensional
---
## Statement

If $X$ and $Y$ are [countable-dimensional](../properties/countable-dimensional.md), then $X \times Y$ is countable-dimensional.

## Proof

If $X = \bigcup_m A_m$ and $Y = \bigcup_n B_n$ with each $A_m$ and $B_n$ zero-dimensional, then $X \times Y = \bigcup_{m, n} (A_m \times B_n)$ is a countable union of zero-dimensional products. $\blacksquare$
