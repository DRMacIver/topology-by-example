---
name: 'The cofinite layer extension is $T_{1/2}$ iff the original space is $T_1$'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.t-half, arg1.t1]
  - [~arg1.t1, result.t-half]
status: lean
lean: TopologyByExample.CofiniteLayer.tHalf_iff
lean_proof: >-
  ⟨TopologyByExample.CofiniteLayer.tHalf_iff.mp,
  TopologyByExample.CofiniteLayer.tHalf_iff.mpr⟩
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$
is [$T_{1/2}$](../properties/t-half.md) if and only if $X$ is
[$T_1$](../properties/t1.md).

## Proof

Every nonempty open set contains infinitely many added points, so
there are no open singletons. Thus $T_{1/2}$ is equivalent to $T_1$,
which the extension [preserves and reflects](cofinite-layer-t1.md). $\blacksquare$
