---
name: The countable compactness criterion
order: 4
status: lean
lean: TopologyByExample.TwoSidedGap.Data.countablyCompactSpace_iff
---
## Statement

The space $X$ is [countably compact](../../../properties/countably-compact.md)
if and only if the layers capture every infinite subset of $\mathbb N$.

## Proof

*If the layers capture every infinite set.* Consider an infinite $S\subseteq X$.
If it meets one ordinal side in infinitely many points, these have an
accumulation point because the [side](ordinal-sides.md) is countably compact.
Indeed, every countable subset of $\omega_1$ is
[bounded](../../../spaces/omega-one/results/countable-sets-bounded.md) and
[closed initial segments are compact](../../../spaces/omega-one/results/closed-initial-segments-compact.md).
Otherwise $S\cap\mathbb N$ is infinite and capture puts infinitely many of
its points in some [compact $K_s(\alpha)$](patches.md). Again there is an
accumulation point. This suffices by the
[$T_1$ criterion for countable compactness](../../../theorems/t1-limit-point-compact-implies-countably-compact.md).

*If $X$ is countably compact.* Suppose an infinite $D\subseteq\mathbb N$
meets each $C_s(\alpha)\setminus C_s(0)$ in only finitely many points.
A block with lower endpoint $0$ can omit those points. Thus no ordinal
point is an accumulation point of $D$, and the natural points are isolated.
This contradicts [limit point compactness](../../../theorems/countably-compact-implies-limit-point-compact.md).
$\blacksquare$
