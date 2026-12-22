---
name: Artinian spaces and the indiscrete double
kind: transfer
operator: indiscrete-double
rule: iff-all
property: artinian
status: lean
lean: TopologyByExample.ArtinianSpace.indiscrete_prod_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md)
$X \times I_2$ is [Artinian](../properties/artinian.md) if and only if $X$ is.

## Proof

The first projection is surjective. Every nonempty basic open set is
the product of an open set in $X$ with the whole indiscrete factor.
The topology is therefore induced by the projection. Apply the
[indiscrete fibre criterion](artinian-indiscrete-fibres.md). $\blacksquare$
