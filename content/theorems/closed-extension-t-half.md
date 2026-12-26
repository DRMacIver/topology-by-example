---
name: 'A closed extension is $T_{1/2}$ iff the original space is $T_1$'
kind: transfer
operator: closed-extension
clauses:
  - [~result.t-half, arg1.t1]
  - [~arg1.t1, result.t-half]
status: lean
lean: TopologyByExample.ClosedExtension.tHalf_iff
lean_proof: >-
  ⟨TopologyByExample.ClosedExtension.tHalf_iff.mp,
  TopologyByExample.ClosedExtension.tHalf_iff.mpr⟩
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[$T_{1/2}$](../properties/t-half.md) if and only if $X$ is
[$T_1$](../properties/t1.md).

## Proof

The new singleton is open. No old singleton is open, since every
nonempty open set contains the new point. As $X$ is closed, an old
singleton is closed in $X^+$ exactly when it is closed in $X$.
Thus the condition is precisely that all singletons of $X$ are closed. $\blacksquare$
