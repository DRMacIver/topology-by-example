---
name: Discrete kernels from meta-Lindelöfness, countable metacompactness and compact neighbourhoods
kind: implication
hypotheses: [countably-metacompact, meta-lindelof, t0, weakly-locally-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_meta_weak_t0
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_0$](../properties/t0.md) space
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen
if it has [compact neighbourhoods](../properties/weakly-locally-compact.md).

## Proof

Each point [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
by countable metacompactness, meta-Lindelöfness and $T_0$.

Cover $X$ by the interiors of compact neighbourhoods. Each is way
below $X$ since a finite part of any open cover of $X$ covers the
corresponding compact neighbourhood.
Take a point-countable open refinement by meta-Lindelöfness.
Its members are still way below $X$, since this condition passes
to smaller open sets. The
[point-countable cover criterion](point-countable-way-below-kernel.md)
now gives the result. $\blacksquare$
