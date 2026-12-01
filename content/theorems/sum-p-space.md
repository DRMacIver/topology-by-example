---
name: Disjoint sums of two P-spaces are P-spaces
kind: transfer
status: lean
lean: TopologyByExample.PSpace.sum
references:
- source: misra-1972
  locator: Proposition 2.2
operator: sum
rule: all-implies
property: p-space
---
## Statement

If $X$ and $Y$ are P-spaces, then $X\sqcup Y$ is a P-space.

## Proof

Intersect a countable family of open sets with each summand. The intersection is open within each summand by its P-space property. A subset of the disjoint sum is open exactly when its intersection with each summand is open. $\blacksquare$
