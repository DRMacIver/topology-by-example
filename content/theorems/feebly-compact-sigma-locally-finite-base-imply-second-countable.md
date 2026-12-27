---
name: 'A σ-locally finite base on a feebly compact space is countable'
kind: implication
hypotheses: [feebly-compact, sigma-locally-finite-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.FeeblyCompactSpace.secondCountable
---
## Statement

A [feebly compact](../properties/feebly-compact.md) space with a
[σ-locally finite base](../properties/sigma-locally-finite-base.md)
is [second countable](../properties/second-countable.md).

## Proof

Write the base as a countable union of locally finite families.
Each has [only finitely many nonempty members](feebly-compact-locally-finite.md),
so their union is countable. $\blacksquare$
