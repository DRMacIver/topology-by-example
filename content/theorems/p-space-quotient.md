---
name: Quotient images of P-spaces are P-spaces
kind: general
status: lean
lean: TopologyByExample.PSpace.of_isQuotientMap
references:
- source: misra-1972
  locator: Proposition 2.2
concerns:
  properties:
  - p-space
---
## Statement

If $q:X\to Y$ is a quotient map and $X$ is a P-space, then $Y$ is a P-space.

## Proof

Let $G$ be a countable intersection of open subsets of $Y$. Its inverse image under $q$ is a countable intersection of open subsets of $X$, hence is open. The quotient topology then makes $G$ open. $\blacksquare$
