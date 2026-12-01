---
name: Lindelöf subsets of Hausdorff P-spaces are closed
kind: general
status: lean
lean: TopologyByExample.PSpace.isClosed_of_isLindelof
references:
- source: misra-1972
  locator: Proposition 4.2(a)
concerns:
  properties:
  - p-space
  - t2
  - lindelof
---
## Statement

Every Lindelöf subset of a Hausdorff P-space is closed.

## Proof

Let $A$ be Lindelöf and $x\notin A$. For every $a\in A$, choose disjoint open neighbourhoods $U_a$ of $x$ and $V_a$ of $a$. Countably many $V_a$ cover $A$. The intersection of the corresponding $U_a$ is an open neighbourhood of $x$ disjoint from $A$. Thus the complement of $A$ is open. $\blacksquare$
