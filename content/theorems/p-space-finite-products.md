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

For any finite index set $J$ and family $(X_i)_{i \in J}$ of [P-spaces](../properties/p-space.md), the product $\prod_{i \in J} X_i$ is a P-space.

## Proof

A product over the empty index set is a one-point space, hence discrete and therefore a P-space. The general case follows by induction on $|J|$ using the theorem that [a binary product of P-spaces is a P-space](product-p-space.md). $\blacksquare$
