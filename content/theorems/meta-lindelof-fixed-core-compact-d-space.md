---
name: Discrete kernels from meta-Lindelöfness, fixed points and core-compactness
kind: implication
hypotheses: [fixed-point-property, meta-lindelof, core-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_meta_core_fixed
---
## Statement

A [meta-Lindelöf](../properties/meta-lindelof.md) space
with the [fixed point property](../properties/fixed-point-property.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen
if it is [core-compact](../properties/core-compact.md).

## Proof

The fixed point property ensures that every point
[specialises to a closed point](fixed-point-property-closed-specialization.md).

By core-compactness, the open sets way below $X$ cover $X$.
Take a point-countable open refinement by meta-Lindelöfness.
Its members are still way below $X$, since this condition passes
to smaller open sets. The
[point-countable cover criterion](point-countable-way-below-kernel.md)
now gives the result. $\blacksquare$
