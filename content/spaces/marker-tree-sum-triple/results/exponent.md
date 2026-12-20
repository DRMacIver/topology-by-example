---
name: "The least common period"
status: lean
order: 2
lean: TopologyByExample.MarkedSheets.MarkerTripleSum.exponent_eq_six
---
## Statement

The least positive integer $m$ such that $g^m$ is the identity for every homeomorphism $g$ of $X$ is $6$.

## Proof

Every permutation of three letters has order dividing $6$, so the [description of the group](sheet-action.md) gives the same bound on every homeomorphism. Constant choices of a transposition and a three-cycle give elements of orders $2$ and $3$. Any common period is divisible by both. $\blacksquare$
