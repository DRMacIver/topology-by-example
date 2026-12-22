---
name: Discrete kernels from meta-Lindelöfness, countable metacompactness and core-compactness
kind: implication
hypotheses: [countably-metacompact, meta-lindelof, t0, core-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_meta_core_t0
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_0$](../properties/t0.md) space
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen
if it is [core-compact](../properties/core-compact.md).

## Proof

Each point [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
by countable metacompactness, meta-Lindelöfness and $T_0$.

By core-compactness, the open sets way below $X$ cover $X$.
Take a point-countable open refinement by meta-Lindelöfness.
Its members are still way below $X$, since this condition passes
to smaller open sets. The
[point-countable cover criterion](point-countable-way-below-kernel.md)
now gives the result. $\blacksquare$
