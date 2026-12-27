---
name: "Regular Gδ-diagonals in normal squares"
kind: general
concerns: {properties: [gdelta-diagonal, t2, regular-gdelta-diagonal, normal]}
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.of_normal_square
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md) with [a Gδ-diagonal](../properties/gdelta-diagonal.md) and its square is [normal](../properties/normal.md), then $X$ has [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md).

## Proof

The diagonal is closed. Inside each of the countably many open sets
whose intersection is the diagonal, normality gives an open neighbourhood
of the diagonal whose closure lies inside that open set. $\blacksquare$
