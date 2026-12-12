---
name: Almost discrete closed extensions
kind: transfer
operator: closed-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.almost-discrete, arg1.subsingleton]
  - [~arg1.subsingleton, result.almost-discrete]
status: lean
lean: TopologyByExample.ClosedExtension.almost_iff
lean_proof: >-
  ⟨TopologyByExample.ClosedExtension.almost_iff.mp,
  TopologyByExample.ClosedExtension.almost_iff.mpr⟩
---
## Statement

For nonempty $X$, the [closed extension](../operators/closed-extension.md) $X^+$ is [almost discrete](../properties/almost-discrete.md) if and only if $X$ has [exactly one point](../properties/subsingleton.md).

## Proof

The added point is isolated and belongs to every nonempty open set. Thus the nonisolated points are precisely the old points. $\blacksquare$
