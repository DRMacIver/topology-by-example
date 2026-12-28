---
name: The $T_{1/2}$ axiom after adjoining two isolated points
kind: transfer
operator: two-open-points
clauses:
  - [~result.t-half, arg1.t1]
  - [~arg1.t1, result.t-half]
status: lean
lean: TopologyByExample.TwoOpenPoints.half_iff
lean_proof: >-
  ⟨TopologyByExample.TwoOpenPoints.half_iff.mp,
  TopologyByExample.TwoOpenPoints.half_iff.mpr⟩
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of $X$ is [$T_{1/2}$](../properties/t-half.md) if and only if $X$
is [$T_1$](../properties/t1.md).

## Proof

The added points have open singletons. No original point has an open
singleton, since every neighbourhood contains both added points.
For these points a singleton is closed in the extension exactly when
it is closed in $X$, as the original copy is closed. $\blacksquare$
