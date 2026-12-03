---
name: Subspaces of P-spaces are P-spaces
kind: general
status: lean
lean: TopologyByExample.PSpace.subtype
references:
- source: misra-1972
  locator: Proposition 2.2
concerns:
  properties:
  - p-space
---
## Statement

Every subspace of a [P-space](../properties/p-space.md) is a P-space.

## Proof

Let $S \subseteq X$ be a subspace of a P-space $X$, and let $\mathcal{V}$ be a countable family of open subsets of $S$. If $\mathcal{V}$ is empty, its intersection is $S$, which is open in $S$. Otherwise list $\mathcal{V} = \{V_n : n \in \mathbb{N}\}$ (allowing repetitions if finite), and write $V_n = S \cap U_n$ with each $U_n$ open in $X$. Then $\bigcap_{n \in \mathbb{N}} V_n = S \cap \bigcap_{n \in \mathbb{N}} U_n$; because $X$ is a P-space, $\bigcap_{n \in \mathbb{N}} U_n$ is open in $X$, so its intersection with $S$ is open in $S$. $\blacksquare$
