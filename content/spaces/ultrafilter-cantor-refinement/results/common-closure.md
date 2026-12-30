---
name: Simultaneous closure in the finer topology
status: lean
lean: TopologyByExample.UltrafilterRows.common
order: 20
---
## Statement

Suppose countably many countable subsets $B_i$ have uncountably
many common closure points in the ordinary Cantor set. Then they
have a common closure point in the [refinement](../index.md).

## Proof

Each $B_i$ is nonempty, so enumerate it as row $i$ of an array $q$.
The common closure hypothesis gives a [witness](witnesses.md) $x_q$.
For each $i$ the list at $x_q$ includes $B_i$, so some row of the
defining array lies entirely in $B_i$. Every neighbourhood of $x_q$
meets this row by the ultrafilter condition. $\blacksquare$
