---
name: When a sum has Lindelöf deleted square
kind: general
concerns: {properties: [lindelof-deleted-square, lindelof]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) if and only if
$X$ and $Y$ have [Lindelöf deleted squares](../properties/lindelof-deleted-square.md) and $X\times Y$ is [Lindelöf](../properties/lindelof.md).

## Proof

The square of the sum splits into four clopen pieces. Deleting the
diagonal leaves the deleted squares of $X$ and $Y$, the product $X\times Y$
and the homeomorphic product $Y\times X$. A finite sum is Lindelöf exactly
when every summand is Lindelöf. $\blacksquare$
