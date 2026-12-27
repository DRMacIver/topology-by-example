---
name: 'Submaximality of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~arg1.discrete, result.submaximal]
status: lean
lean: TopologyByExample.DiscreteTailExtension.submaximal_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.submaximal_iff.mp,
  TopologyByExample.DiscreteTailExtension.submaximal_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [submaximal](../properties/submaximal.md) if and only if
$X$ is [discrete](../properties/discrete.md).

## Proof

Apply the [submaximality criterion](isolated-complement-submaximal.md)
to the closed subspace of roots. Its complement consists of the
[isolated leaves and is dense](discrete-tail-extension-dense-isolated-points.md). $\blacksquare$
