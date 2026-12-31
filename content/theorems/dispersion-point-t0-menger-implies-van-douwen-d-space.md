---
name: 'Menger T₀ spaces with a dispersion point are D-spaces'
kind: implication
hypotheses: [t0, has-dispersion-point, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.vanDouwen_menger_dispersion_point
---
## Statement

Every [Menger](../properties/menger.md) [$T_0$](../properties/t0.md)
space with a [dispersion point](../properties/has-dispersion-point.md)
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Every point [specialises to a closed point](dispersion-point-t0-closed-specialisations.md),
so the [Menger theorem on closed points](menger-closed-specializations.md)
applies. $\blacksquare$
