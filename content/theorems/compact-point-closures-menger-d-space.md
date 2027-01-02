---
name: 'Discrete kernels in Menger $T_0$ spaces with compact point closures'
kind: implication
hypotheses: [compact-point-closures, t0, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.CompactPointClosures.vanDouwen_of_menger
---
## Statement

If a [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md) is
[Menger](../properties/menger.md), it is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Every point has a
[closed specialisation](compact-point-closures-closed-specialisations.md).
The [Menger criterion for discrete kernels](menger-closed-specializations.md)
now applies. $\blacksquare$
