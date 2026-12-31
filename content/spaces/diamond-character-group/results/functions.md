---
name: 'Strong fan tightness without compact generation in the full function space'
status: lean
lean: TopologyByExample.Alpha.CompactDual.ambient
order: 1
---
## Statement

For the [group $G$](../../diamond-k-rothberger-group/index.md) and
$F=\mathbb Z/2\mathbb Z$ discrete, the
[compact-open space](../../../glossary/compact-open-topology.md)
$C_k(G,F)$ has [countable strong fan tightness](../../../properties/countable-strong-fan-tightness.md).
It is neither a [$k_1$-space](../../../properties/k1-space.md)
nor a [$k_2$-space](../../../properties/k2-space.md).

## Proof

The [compact-open selection theorem](../../../theorems/compact-open-k-rothberger.md)
applies since $G$ is [$k$-Rothberger](../../diamond-k-rothberger-group/k-rothberger.md).
The [character group](../index.md) is closed in $C_k(G,F)$.
Indeed, the conditions $f(0)=0$ and $f(x+y)=f(x)+f(y)$ for fixed
$x,y\in G$ are closed by continuity of point evaluations.

This closed subspace is Hausdorff,
[anticompact](../anticompact.md) and [nondiscrete](../discrete.md).
It [cannot be a $k_1$-space](../../../theorems/k1-space-anticompact-t1-implies-discrete.md).
Since [closed subspaces inherit compact coherence](../../../theorems/closed-subspace-k1.md),
the full space also fails to be a $k_1$-space and hence
[fails to be a $k_2$-space](../../../theorems/k2-space-implies-k1-space.md).
$\blacksquare$
