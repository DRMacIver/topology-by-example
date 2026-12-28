---
name: Specialization in quasi-regular almost P-spaces with σ-locally finite π-bases
kind: implication
hypotheses: [almost-p-space, quasi-regular, sigma-locally-finite-pi-base]
conclusion: r0
status: lean
lean: TopologyByExample.AlmostPSpace.r0_of_quasiRegular_piBase
---
## Statement

A [quasi-regular](../properties/quasi-regular.md)
[almost P-space](../properties/almost-p-space.md)
with a [σ-locally finite π-base](../properties/sigma-locally-finite-pi-base.md)
is [$R_0$](../properties/r0.md).

## Proof

The [saturation test](almost-p-space-sigma-locally-finite-pi-base-criterion.md)
gives nonempty interior for the saturation of every singleton.
Quasi-regularity then makes
[specialization symmetric](quasi-regular-saturations-imply-r0.md). $\blacksquare$
