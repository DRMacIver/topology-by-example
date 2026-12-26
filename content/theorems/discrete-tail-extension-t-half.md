---
name: 'The $T_{1/2}$ condition for a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.t-half, arg1.t1]
  - [~arg1.t1, result.t-half]
status: lean
lean: TopologyByExample.DiscreteTailExtension.tHalf_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.tHalf_iff.mp,
  TopologyByExample.DiscreteTailExtension.tHalf_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [$T_{1/2}$](../properties/t-half.md) if and only if
$X$ is [$T_1$](../properties/t1.md).

## Proof

The roots form a closed copy of $X$ whose complement consists of
[isolated points and is dense](discrete-tail-extension-dense-isolated-points.md).
The [$T_{1/2}$ criterion](isolated-complement-t-half.md) applies. $\blacksquare$
