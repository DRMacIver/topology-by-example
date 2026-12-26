---
name: The square is not normal
status: lean
lean: TopologyByExample.SouslinDowker.Point.not_normal_square
---
## Statement

The square $X\times X$ is not normal.

## Proof

Take a point $p$ of rank one at a nonzero limit height. From each
$U(p,i)$ choose a point of rank zero using the horizontal condition.
These points differ from $p$ and converge to it, since the basic sets
decrease. [Normality of the product](../../../theorems/normal-product-convergent-sequence.md)
would therefore give countable paracompactness of $X$, since the second
factor is [Hausdorff](../t2.md). This would imply
[countable metacompactness](../../../theorems/countably-paracompact-implies-countably-metacompact.md),
contradicting the [rank-tail obstruction](../countably-metacompact.md). $\blacksquare$
