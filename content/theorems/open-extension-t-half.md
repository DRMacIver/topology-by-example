---
name: 'An open extension is $T_{1/2}$ iff the original space is discrete'
kind: transfer
operator: open-extension
clauses:
  - [~result.t-half, arg1.discrete]
  - [~arg1.discrete, result.t-half]
status: lean
lean: TopologyByExample.OpenExtension.tHalf_iff
lean_proof: >-
  ⟨TopologyByExample.OpenExtension.tHalf_iff.mp,
  TopologyByExample.OpenExtension.tHalf_iff.mpr⟩
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is
[$T_{1/2}$](../properties/t-half.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The new singleton is closed, and the new point lies in the closure of
each old singleton. Thus every old singleton must be open for $T_{1/2}$
to hold. Since $X$ is open in the extension, this is exactly discreteness
of $X$. $\blacksquare$
