---
name: Almost discrete open extensions
kind: transfer
operator: open-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.almost-discrete, arg1.discrete]
  - [~arg1.discrete, result.almost-discrete]
status: lean
lean: TopologyByExample.OpenExtension.almost_iff
lean_proof: >-
  ⟨TopologyByExample.OpenExtension.almost_iff.mp,
  TopologyByExample.OpenExtension.almost_iff.mpr⟩
---
## Statement

For nonempty $X$, the [open extension](../operators/open-extension.md) $X^{\triangledown}$ is [almost discrete](../properties/almost-discrete.md) if and only if $X$ is [discrete](../properties/discrete.md).

## Proof

The new point is nonisolated since its only neighbourhood is the whole space. An old point is isolated exactly when it is isolated in $X$, because $X$ is open in the extension. Hence only the new point is nonisolated exactly when all old points are isolated. $\blacksquare$
