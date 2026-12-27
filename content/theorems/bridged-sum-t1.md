---
name: A bridged sum is T₁ iff both summands are
kind: transfer
operator: bridged-sum
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.BridgedSum.t1_iff
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$ is
[T₁](../properties/t1.md) if and only if $X$ and $Y$
are both T₁.

## Proof

Suppose the summands are T₁ and let $p$ and $q$ be distinct points
of the bridged sum. A retraction onto the interval or a nonempty summand
sends them to distinct points. Pull back the complement of the image
singleton of $q$ to obtain an open neighbourhood of $p$ missing $q$.
Thus each singleton is closed.

Conversely, each summand is a subspace, so its singletons are closed
whenever those of the bridged sum are. $\blacksquare$
