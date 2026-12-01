---
name: Disjoint unions of P-spaces are P-spaces
kind: general
status: lean
lean: TopologyByExample.PSpace.sigma
references:
- source: misra-1972
  locator: Proposition 2.2
concerns:
  properties:
  - p-space
  operators:
  - sum
---
## Statement

For any family of P-spaces $X_i$, the disjoint union $\bigsqcup_iX_i$ is a P-space.

## Proof

The intersection of countably many open sets restricts to an open set in each summand. These restrictions together form an open subset of the disjoint union. $\blacksquare$
