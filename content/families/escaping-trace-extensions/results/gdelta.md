---
name: 'When all closed sets are $G_\delta$'
order: 28
status: lean
lean: TopologyByExample.EscapingTraces.Data.gdelta_space_iff
---
## Statement

Every [closed subset of $Y$ is a $G_\delta$](../../../properties/gdelta-space.md)
if and only if this holds in $X$ and [avoidance](avoidance.md) holds.

## Proof

*Sufficiency.* For a closed $S\subseteq Y$ the set $S\cap X$ is
closed in $X$. Apply the [test on $X$](delta.md).

*Necessity.* Every closed subset of $X$ is closed in $Y$
by the [closed embedding](embedding.md), so restrict its
$G_\delta$ representation to $X$. In particular $X$ is a
$G_\delta$ in $Y$, giving [avoidance](avoidance.md). $\blacksquare$
