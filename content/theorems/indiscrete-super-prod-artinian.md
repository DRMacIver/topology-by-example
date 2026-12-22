---
name: Artinian spaces and the double-power-continuum indiscrete product
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.indiscrete_prod_iff
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md)
$X \times I_{2^{2^{\mathfrak{c}}}}$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The first projection is surjective. Every nonempty basic open set is
the product of an open set in $X$ with the whole indiscrete factor.
The topology is therefore induced by the projection. Apply the
[indiscrete fibre criterion](artinian-indiscrete-fibres.md). $\blacksquare$
