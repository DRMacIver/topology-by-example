---
name: 'Cofinite row extensions reflect the D-space property'
kind: transfer
operator: cofinite-row
clauses:
  - [~result.van-douwen-d-space, arg1.van-douwen-d-space]
status: lean
lean: TopologyByExample.CofiniteRow.vanDouwenD
---
## Statement

If the [cofinite row extension](../operators/cofinite-row.md) of $X$ is
a [D-space](../properties/van-douwen-d-space.md), then $X$ is a D-space.

## Proof

Given a neighbourhood assignment on $X$, adjoin the row to each
assigned set and assign each row point its singleton.
Take a closed discrete kernel in the extension. Its intersection with $X$
is closed and discrete in $X$. The assigned neighbourhoods of these
remaining points cover $X$ because no row point was assigned a set
meeting $X$. $\blacksquare$
