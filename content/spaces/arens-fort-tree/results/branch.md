---
name: Each branch is an open copy of the Arens–Fort space
order: 2
status: lean
lean: TopologyByExample.BranchRows.branch_copy
---
## Statement

For a tip $x$, its union with the rows $R_{x|n}$ for $n\ge 0$ is a
clopen subspace homeomorphic to the [Arens–Fort space](../../arens-fort-space/index.md).

## Proof

The branch is the basic neighbourhood with $N=0$ and all cutoffs zero,
hence [clopen](../zero-dimensional.md).

Send the distinguished point $(0,0)$ to $x$. Send $(0,k+1)$ to position
$k$ in the row of the empty word. For $n>0$ send $(n,k)$ to position
$k$ in $R_{x|n}$. This is a bijection, and every point except the
distinguished one on each side is isolated. Neighbourhoods of that
point contain a tail of every sufficiently late column or row,
respectively. The bijection preserves this condition in both directions.
$\blacksquare$
