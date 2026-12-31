---
name: 'Menger $T_{1/2}$ spaces are D-spaces'
kind: implication
hypotheses: [t-half, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.OnePointTests.dSpace_menger_tHalf
---
## Statement

Every [$T_{1/2}$](../properties/t-half.md)
[Menger](../properties/menger.md) space is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
Thus the [Menger D-space theorem on the closed points](menger-closed-specializations.md)
applies. $\blacksquare$
