---
name: 'The common-rank diagonal is closed'
order: 5
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.isClosed_diagonal
---
## Statement

For $n\geq0$ the [common-rank diagonal](diagonal-size.md) $D_n$ is closed in $X_n^{n+1}$.

## Proof

A tuple belongs to $D_n$ exactly when its $i$th point is on sheet $i$ for each $i=0,\ldots,n$ and the scale functions of all its points agree at every position. Indeed distinct ranks give distinct [scale functions](../../../theorems/bounding-scales.md). Each requirement on a sheet label is closed. Each equality at a fixed position is closed as well, since the two entries are continuous functions to the discrete natural numbers. Their intersection is closed. $\blacksquare$
