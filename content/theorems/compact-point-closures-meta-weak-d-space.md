---
name: 'Discrete kernels from compact neighbourhoods, meta-Lindelöfness and compact point closures'
kind: implication
hypotheses: [compact-point-closures, t0, meta-lindelof, weakly-locally-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.CompactPointClosures.vanDouwen_of_meta_weak
---
## Statement

If a [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md) is
[meta-Lindelöf](../properties/meta-lindelof.md) and
[weakly locally compact](../properties/weakly-locally-compact.md), it is
a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Cover the space by interiors of compact neighbourhoods and take a
point-countable open refinement. Every open cover of the space has
a finite subfamily covering any specified refinement member, since
it lies in one of the compact sets.
Every point has a
[closed specialisation](compact-point-closures-closed-specialisations.md).
Apply the [point-countable cover criterion](point-countable-way-below-kernel.md). $\blacksquare$
