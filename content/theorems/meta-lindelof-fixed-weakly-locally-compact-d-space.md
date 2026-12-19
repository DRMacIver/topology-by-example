---
name: Discrete kernels from meta-Lindelöfness, fixed points and compact neighbourhoods
kind: implication
hypotheses: [fixed-point-property, meta-lindelof, weakly-locally-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_meta_weak_fixed
---
## Statement

A [meta-Lindelöf](../properties/meta-lindelof.md) space
with the [fixed point property](../properties/fixed-point-property.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen
if it has [compact neighbourhoods](../properties/weakly-locally-compact.md).

## Proof

The fixed point property ensures that every point
[specialises to a closed point](fixed-point-property-closed-specialization.md).

Cover $X$ by the interiors of compact neighbourhoods. Each is way
below $X$ since a finite part of any open cover of $X$ covers the
corresponding compact neighbourhood.
Take a point-countable open refinement by meta-Lindelöfness.
Its members are still way below $X$, since this condition passes
to smaller open sets. The
[point-countable cover criterion](point-countable-way-below-kernel.md)
now gives the result. $\blacksquare$
