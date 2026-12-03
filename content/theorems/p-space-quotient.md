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

If $q : X \to Y$ is a quotient map and $X$ is a [P-space](../properties/p-space.md), then $Y$ is a P-space.

## Proof

Let $\mathcal{U}$ be a countable family of open subsets of $Y$, and set $G = \bigcap \mathcal{U}$. Then $q^{-1}(G) = \bigcap_{U \in \mathcal{U}} q^{-1}(U)$ is a countable intersection of open subsets of the P-space $X$, hence open in $X$. Because $q$ is a quotient map, it follows that $G$ is open in $Y$. $\blacksquare$
