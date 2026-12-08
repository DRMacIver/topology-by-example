---
name: Lindelöf zero-dimensional spaces have dimension at most one
kind: implication
hypotheses:
- lindelof
- zero-dimensional
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.PolishSpaces.zeroDimensional_lindelof_dimAtMostOne
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [zero-dimensional](../properties/zero-dimensional.md) space [has dimension at most one](../properties/dim-at-most-one.md).

## Proof

Given any finite open cover $(U_i)_{i < m}$, choose clopen refinements around each point, extract a countable subcover by the Lindelöf property, and disjointify it into pairwise disjoint clopen sets. Grouping them by the cover index yields a pairwise disjoint open shrinking (order at most $1 \le 2$). $\blacksquare$
