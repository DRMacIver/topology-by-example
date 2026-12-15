---
name: A disjoint sum is a Moore space iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: moore-space
status: lean
lean: TopologyByExample.SatX2.moore_sum_iff
---
## Statement

$X \sqcup Y$ is a [Moore space](../properties/moore-space.md) if and only if $X$ and $Y$ are both Moore spaces.

## Proof

A Moore space is a regular Hausdorff developable space. A disjoint sum is [regular](sum-regular.md) if and only if both summands are, [Hausdorff](sum-t2.md) if and only if both are, and [developable](sum-developable.md) if and only if both are. $\blacksquare$
