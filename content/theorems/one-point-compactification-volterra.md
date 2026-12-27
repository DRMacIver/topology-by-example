---
name: 'One-point compactification preserves and reflects the Volterra property'
kind: transfer
operator: one-point-compactification
rule: iff-all
property: volterra
status: lean
lean: TopologyByExample.VolterraSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [Volterra](../properties/volterra.md) if and only if $X$ is Volterra.

## Proof

If $X$ is noncompact, it is a [dense open subspace](dense-open-subspace-volterra.md)
of the compactification. If $X$ is compact, the point at infinity is isolated,
so the compactification is a [disjoint sum](sum-volterra.md) of $X$
with a singleton. A singleton is Volterra. $\blacksquare$
