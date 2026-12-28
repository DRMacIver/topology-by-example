---
name: Quasi-sobriety of nodec almost P-spaces with σ-locally finite π-bases
kind: implication
hypotheses: [nodec, almost-p-space, sigma-locally-finite-pi-base]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.NodecSpace.quasiSober_of_piBase
---
## Statement

A [nodec](../properties/nodec.md)
[almost P-space](../properties/almost-p-space.md)
with a [σ-locally finite π-base](../properties/sigma-locally-finite-pi-base.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

The [saturation test](almost-p-space-sigma-locally-finite-pi-base-criterion.md)
gives nonempty interior for the saturation of every singleton.
Apply the [nodec criterion for quasi-sobriety](nodec-saturations-imply-quasi-sober.md). $\blacksquare$
