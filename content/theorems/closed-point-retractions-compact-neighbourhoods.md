---
name: 'Compact neighbourhood closures from a retraction to the closed points'
kind: general
concerns:
  properties: [weakly-locally-compact, core-compact, locally-relatively-compact]
status: lean
lean: TopologyByExample.ClosedPointRetraction.relative
---
## Statement

Write $P$ for the closed points of $X$. Suppose that $P$ is
[Hausdorff](../properties/t2.md) and that $r:X\to P$ is continuous
with $r(x)\in\overline{\{x\}}$ for each $x$. If $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md) or
[core-compact](../properties/core-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The map $r$ fixes every closed point. In the first case a compact
neighbourhood of $p\in P$ maps to a compact neighbourhood of $p$ in $P$,
since its image contains its intersection with $P$.

In the second case $P$ is core-compact. Indeed, for an open neighbourhood
$U$ of $p$ in $P$, take an open neighbourhood $V$ of $p$ in $X$ way
below $r^{-1}(U)$. Pulling back any open cover of $U$ shows that
$V\cap P$ is way below $U$. The Hausdorff space $P$ is [sober](t2-implies-sober.md), hence
[locally compact](sober-core-compact-implies-locally-compact.md).

For any $x$, take a compact neighbourhood $K$ of $r(x)$ in $P$.
Then $r^{-1}(K)$ is a closed neighbourhood of $x$. It is compact,
because finitely many members of any open cover suffice to cover
$K$, and an open set containing $r(y)$ also contains $y$. The
interior of $r^{-1}(K)$ therefore has compact closure. $\blacksquare$
