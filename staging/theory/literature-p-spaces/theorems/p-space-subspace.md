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

Every subspace of a P-space is a P-space.

## Proof

Let $S \subseteq X$ and write each member of a countable family of open subsets of $S$ as $S \cap U_n$, where $U_n$ is open in $X$. Their intersection is $S \cap \bigcap_n U_n$. The latter intersection is open in $X$, so its intersection with $S$ is open in $S$. A nonempty finite family may be listed with repetitions; the empty family has intersection $S$, which is open in itself. $\blacksquare$
