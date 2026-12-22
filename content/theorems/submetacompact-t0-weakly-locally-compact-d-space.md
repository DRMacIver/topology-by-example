---
name: Discrete kernels from submetacompactness and compact neighbourhoods
kind: implication
hypotheses: [submetacompact, t0, weakly-locally-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_submetacompact_weaklyLocallyCompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[$T_0$](../properties/t0.md) space with [compact neighbourhoods](../properties/weakly-locally-compact.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Cover $X$ by the interiors of compact neighbourhoods. Every closed
subset of $X$ contained in a member of this cover is a closed subset
of the corresponding compact neighbourhood, hence compact.

Each of these closed subsets is therefore a
[compact $T_0$ space and hence a D-space](compact-t0-implies-van-douwen-d-space.md).
Apply the [submetacompact refinement criterion](submetacompact-closed-subspaces-kernel.md). $\blacksquare$
