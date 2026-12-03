---
name: Countable subsets of T1 P-spaces are closed
kind: general
status: lean
lean: TopologyByExample.PSpace.isClosed_of_countable
references:
- source: misra-1972
  locator: Proposition 4.1, proof
concerns:
  properties:
  - p-space
---
## Statement

Every countable subset of a [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is closed.

## Proof

Let $A \subseteq X$ be a countable subset of a T₁ P-space $X$. For each $a \in A$, the complement $X \setminus \{a\}$ is open because $X$ is T₁. Hence $X \setminus A = \bigcap_{a \in A} (X \setminus \{a\})$ is a countable intersection of open sets, which is open by the P-space property. Therefore $A$ is closed. $\blacksquare$
