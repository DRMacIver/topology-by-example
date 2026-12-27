---
name: 'Cofinite row extensions reflect countable metacompactness'
kind: transfer
operator: cofinite-row
clauses:
  - [~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.CofiniteRow.countablyMetacompact
---
## Statement

If the [cofinite row extension](../operators/cofinite-row.md) of $X$ is
[countably metacompact](../properties/countably-metacompact.md),
then $X$ is countably metacompact.

## Proof

For nonempty $X$ extend a countable open cover by adjoining the row
to each member. A point-finite open refinement in the extension restricts
to a point-finite open refinement in $X$. The empty space is countably
metacompact as well. $\blacksquare$
