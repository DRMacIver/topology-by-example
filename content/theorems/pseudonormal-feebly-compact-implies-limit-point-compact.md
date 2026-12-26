---
name: Pseudonormal feebly compact spaces are limit point compact
kind: implication
hypotheses: [pseudonormal, feebly-compact]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.limitPointCompact
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[feebly compact](../properties/feebly-compact.md) space is [limit point compact](../properties/limit-point-compact.md).

## Proof

In a pseudonormal space an infinite set without an accumulation point
would give a [locally finite sequence of nonempty open sets](pseudonormal-locally-finite-open-limit-points.md).
The [local finiteness criterion](feebly-compact-local-finiteness-criterion.md)
for feeble compactness rules this out. $\blacksquare$
