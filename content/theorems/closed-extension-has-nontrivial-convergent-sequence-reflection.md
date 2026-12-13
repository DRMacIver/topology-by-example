---
name: Injective convergent sequences and closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~result.has-nontrivial-convergent-sequence, arg1.has-nontrivial-convergent-sequence]
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.sequence_reflect"
status: lean
lean: TopologyByExample.ClosedExtension.sequence_reflect
---
## Statement

If the [closed extension](../operators/closed-extension.md) $X^+$ has [an injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md), then $X$ has an injective convergent sequence.

## Proof

An injective sequence meets the new point at most once, so a tail lies in $X$. Since $X$ is closed, the limit also belongs to $X$, and the tail converges there. $\blacksquare$
