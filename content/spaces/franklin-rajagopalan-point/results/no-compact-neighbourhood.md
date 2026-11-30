---
name: The point $\infty$ has no compact neighbourhood
status: lean
lean: TopologyByExample.FranklinRajagopalanPoint.not_exists_isCompact_mem_nhds_infty
order: 6
---
## Statement

No compact subset of $Z$ is a neighbourhood of $\infty$.

## Proof

Suppose that $K$ is one. Every point $x$ of $X$ has a compact neighbourhood $L$ in
$X$, since $X$ is [weakly locally compact](../../franklin-rajagopalan-space/weakly-locally-compact.md),
and $L$ is also a compact neighbourhood of $x$ in $Z$, since $X$ is
[an open subspace of $Z$](open-subspace.md). So $Z$ would be weakly locally compact.
It is Hausdorff, being [totally separated](../totally-separated.md), so it would be
regular, since [weakly locally compact Hausdorff spaces are regular](../../../theorems/t2-weakly-locally-compact-implies-regular.md).
But it is [not regular](../regular.md). $\blacksquare$
