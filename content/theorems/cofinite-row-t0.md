---
name: 'The Kolmogorov axiom in cofinite row extensions'
kind: transfer
operator: cofinite-row
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.CofiniteRow.t0_iff
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of $X$ is
[$T_0$](../properties/t0.md) if and only if $X$ is.

## Proof

If $X$ is $T_0$, distinguish two original points by an open set in
$X$ and adjoin the entire row. Each row point is isolated, so its
singleton distinguishes it from any other point.
Conversely $X$ is a subspace, and hence inherits the $T_0$ axiom. $\blacksquare$
