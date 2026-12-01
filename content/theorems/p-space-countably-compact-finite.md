---
name: Countably compact T1 P-spaces are finite
kind: general
status: lean
lean: TopologyByExample.PSpace.finite_of_countablyCompactSpace
references:
- source: misra-1972
  locator: Proposition 4.1
concerns:
  properties:
  - p-space
---
## Statement

Every countably compact T₁ P-space is finite.

## Proof

If $X$ were infinite, choose a countably infinite subset $A$. It is [closed](p-space-countable-closed.md), so it is countably compact. Its subspace topology is a P-space topology, and hence is [discrete](p-space-countable-discrete.md). The countable cover of $A$ by its singletons has no finite subcover, a contradiction. $\blacksquare$
