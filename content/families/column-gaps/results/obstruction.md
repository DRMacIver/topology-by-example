---
name: The diagonal at the cutoff
order: 9
when: [bounded]
status: lean
lean: TopologyByExample.ColumnGap.Data.not_covers_of_bounded
---
## Statement

If the layer increments admit a common cutoff, there is an infinite
subset of the array meeting each column and each increment in a finite
set.

## Proof

For a common cutoff $g$ take $\{(n,g(n)):n\in\mathbb N\}$. This graph
has just one point in each column. Each increment meets it in a finite
set by the definition of the cutoff. $\blacksquare$
