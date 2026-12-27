---
name: 'The private extension is $T_{1/2}$ iff the original space is $T_1$'
kind: transfer
operator: private-extension
clauses:
  - [~result.t-half, arg1.t1]
  - [~arg1.t1, result.t-half]
status: lean
lean: TopologyByExample.PrivateExtension.tHalf_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateExtension.tHalf_iff.mp,
  TopologyByExample.PrivateExtension.tHalf_iff.mpr⟩
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ is
[$T_{1/2}$](../properties/t-half.md) if and only if $X$ is
[$T_1$](../properties/t1.md).

## Proof

The original copy of $X$ is closed, and its complement is a
[dense set of isolated points](private-extension-dense-isolated-points.md).
Apply the [criterion for such closed subspaces](isolated-complement-t-half.md). $\blacksquare$
