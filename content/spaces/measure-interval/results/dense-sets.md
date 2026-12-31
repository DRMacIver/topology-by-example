---
name: 'Dense sets are exactly sets of outer measure one'
order: 2
status: lean
lean: TopologyByExample.MeasureInterval.example_dense_iff
---
## Statement

A set $D\subseteq X$ is dense in $X$ if and only if
$\lambda^*(D)=1$.

## Proof

*Density gives full outer measure.* Taking closure in $X$
[preserves outer measure](../../../theorems/measure-traces-full-outer-measure.md),
and $\lambda(X)=1$.

*Full outer measure gives density.* If $D$ misses a nonempty
open set $U$, then $U$ is [Lebesgue measurable](borel-sets.md)
and has [positive measure](../../../theorems/measure-traces-null.md).
Thus $\lambda^*(D)\leq 1-\lambda(U)<1$. $\blacksquare$
