---
name: 'Discrete kernels from core-compactness, meta-Lindelöfness and compact point closures'
kind: implication
hypotheses: [compact-point-closures, t0, meta-lindelof, core-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.CompactPointClosures.vanDouwen_of_meta_core
---
## Statement

If a [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md) is
[meta-Lindelöf](../properties/meta-lindelof.md) and
[core-compact](../properties/core-compact.md), it is
a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Cover the space by open sets way below the whole space.
Pass to a point-countable open refinement. Each member remains way
below the whole space because it is contained in an original member.
Every point has a
[closed specialisation](compact-point-closures-closed-specialisations.md).
The [point-countable cover criterion](point-countable-way-below-kernel.md)
gives the required kernels. $\blacksquare$
