---
name: The product of two σ-connected spaces is σ-connected
kind: transfer
operator: product
rule: all-implies
property: sigma-connected
status: lean
lean: TopologyByExample.RadialMore.prod
---
## Statement

If $X$ and $Y$ are σ-connected, then so is $X\times Y$.

## Proof

Restrict a countable partition into closed sets to each horizontal
and vertical slice. Each slice lies in one part. To see that $(x,y)$
and $(u,v)$ belong to the same part, first pass to $(u,y)$ in the
horizontal slice and then to $(u,v)$ in the vertical one. $\blacksquare$
