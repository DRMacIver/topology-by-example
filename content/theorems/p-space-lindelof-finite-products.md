---
name: Finite products of Lindelöf P-spaces are Lindelöf
kind: general
status: lean
lean: TopologyByExample.PSpace.lindelofSpace_pi
references:
- source: misra-1972
  locator: Proposition 4.2(h), iterated
concerns:
  properties:
  - p-space
  - lindelof
  operators:
  - product
---
## Statement

For a finite set $I$, if each $X_i$ is a Lindelöf P-space, then $\prod_{i\in I}X_i$ is Lindelöf.

## Proof

The empty product is compact. Inductively, a finite product of the factors is a [P-space](p-space-finite-products.md), and [multiplying a Lindelöf P-space by another Lindelöf space](p-space-lindelof-product.md) preserves the Lindelöf property. $\blacksquare$
