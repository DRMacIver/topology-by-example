---
name: Finite products of P-spaces are P-spaces
kind: general
status: lean
lean: TopologyByExample.PSpace.pi
references:
- source: misra-1972
  locator: Proposition 2.2
concerns:
  properties:
  - p-space
  operators:
  - product
---
## Statement

For a finite set $I$, if each $X_i$ is a P-space, then $\prod_{i\in I}X_i$ is a P-space.

## Proof

A product over the empty index set is a one-point space, hence discrete. The result follows by induction on the number of factors using [binary products](product-p-space.md). $\blacksquare$
