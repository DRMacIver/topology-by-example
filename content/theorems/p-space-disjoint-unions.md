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

For any family $(X_i)_{i \in J}$ of [P-spaces](../properties/p-space.md), the disjoint union $\bigsqcup_{i \in J} X_i$ is a P-space.

## Proof

Let $(U_n)_{n \in \mathbb{N}}$ be a countable family of open subsets of $\bigsqcup_{i \in J} X_i$. For each $i \in J$, the intersection $\bigl(\bigcap_{n \in \mathbb{N}} U_n\bigr) \cap X_i = \bigcap_{n \in \mathbb{N}} (U_n \cap X_i)$ is a countable intersection of open subsets of the P-space $X_i$, hence open in $X_i$. By definition of the disjoint-union topology, $\bigcap_{n \in \mathbb{N}} U_n$ is open in $\bigsqcup_{i \in J} X_i$. $\blacksquare$
