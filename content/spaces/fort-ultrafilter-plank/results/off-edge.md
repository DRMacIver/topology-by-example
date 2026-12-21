---
name: Countable compactness off the punctured edge
status: lean
lean: TopologyByExample.FortBeta.countablyCompact
---
## Statement

The subspace $X\setminus D=F\times(K\setminus\{p\})$ is
[countably compact](../../../properties/countably-compact.md).

## Proof

Suppose a sequence in this subspace has no cluster point there.
For any open neighbourhood $V$ of $p$, the set $F\times(K\setminus V)$
is compact and misses the edge. Only finitely many terms can lie in it.
Thus the second coordinates converge to $p$.

The space $K$ is [extremally disconnected](../../stone-cech-naturals/extremally-disconnected.md)
and Hausdorff, so [every convergent sequence is eventually constant](../../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
The second coordinates all differ from $p$, a contradiction. $\blacksquare$
