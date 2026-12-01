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

Every countable subset of a T₁ P-space is closed.

## Proof

For a countable subset $A$, its complement is the intersection of the open sets $X \setminus \{a\}$ over $a \in A$. This intersection is open by the P-space property, so $A$ is closed. $\blacksquare$
