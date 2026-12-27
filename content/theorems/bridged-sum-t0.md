---
name: A bridged sum is T₀ iff both summands are
kind: transfer
operator: bridged-sum
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.BridgedSum.t0_iff
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$ is
[T₀](../properties/t0.md) if and only if $X$ and $Y$
are both T₀.

## Proof

Given two distinct points, some retraction onto the interval or a
nonempty summand sends them to distinct points. If both summands are
T₀, the target has an open set containing exactly one of these images.
Its inverse image separates the original points in the same way.

Conversely, the two summands embed in the bridged sum, and the T₀
property passes to subspaces. $\blacksquare$
