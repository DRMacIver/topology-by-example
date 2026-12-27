---
name: 'Finite unions of clopen rectangles'
kind: general
concerns:
  properties: [compact, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.clopen_subset_finiteUnions
---
## Statement

Let $Y$ be [compact](../properties/compact.md). If every locally
constant map from $X$ into the power set of $Y$ has finite range,
each clopen subset of $X\times Y$ is a finite union of rectangles
$A\times B$ with $A$ and $B$ clopen in the respective factors.

## Proof

For a clopen set $W$ the [section map](compact-factor-locally-constant-sections.md)
$x\mapsto W_x$ is locally constant, so it has finite range. For each
value $B$ the fibre $A_B=\{x:W_x=B\}$ is clopen and $B$ is a clopen
section. Then $W$ is the union of the rectangles $A_B\times B$. $\blacksquare$
