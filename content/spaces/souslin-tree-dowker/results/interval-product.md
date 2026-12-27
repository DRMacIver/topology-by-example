---
name: The interval product is not normal
status: lean
lean: TopologyByExample.SouslinDowker.Point.not_normal_prod_unitInterval
---
## Statement

The space $X\times[0,1]$ is not normal.

## Proof

Since $1/(n+1)$ converges to zero, the
[convergent sequence criterion](../../../theorems/normal-product-convergent-sequence.md)
would give countable paracompactness of $X$. This entails
[countable metacompactness](../../../theorems/countably-paracompact-implies-countably-metacompact.md),
excluded by the [closed rank tails](../countably-metacompact.md). $\blacksquare$
