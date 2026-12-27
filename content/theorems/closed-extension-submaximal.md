---
name: 'A closed extension is submaximal iff the original space is discrete'
kind: transfer
operator: closed-extension
clauses:
  - [~result.submaximal, arg1.discrete]
  - [~arg1.discrete, result.submaximal]
status: lean
lean: TopologyByExample.ClosedExtension.submaximal_iff
lean_proof: >-
  ⟨TopologyByExample.ClosedExtension.submaximal_iff.mp,
  TopologyByExample.ClosedExtension.submaximal_iff.mpr⟩
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[submaximal](../properties/submaximal.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The closed extension has [dense isolated points](closed-extension-dense-isolated-points.md).
In such a space [submaximality implies the nodec condition](submaximal-implies-nodec.md)
and [conversely](nodec-dense-isolated-points-imply-submaximal.md).
Now apply the [nodec criterion](closed-extension-nodec.md). $\blacksquare$
