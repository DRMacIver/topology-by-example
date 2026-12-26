---
name: 'The nodec property of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.nodec, arg1.discrete]
  - [~arg1.discrete, result.nodec]
status: lean
lean: TopologyByExample.DiscreteTailExtension.nodec_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.nodec_iff.mp,
  TopologyByExample.DiscreteTailExtension.nodec_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [nodec](../properties/nodec.md) if and only if
$X$ is [discrete](../properties/discrete.md).

## Proof

The roots form a closed copy of $X$ with
[dense isolated complement](discrete-tail-extension-dense-isolated-points.md).
Apply the [nodec criterion](isolated-complement-nodec.md). $\blacksquare$
