---
name: Complete Baireness and the countable indiscrete product
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.prod_indiscrete_iff
---
## Statement

A space $X$ is [completely Baire](../properties/completely-baire.md)
if and only if its [countable indiscrete product](../operators/indiscrete-countable-prod.md) is completely Baire.

## Proof

Projection onto $X$ is surjective since the indiscrete factor
is nonempty. Every open set in the product is a preimage under
this projection since the second factor is indiscrete.
Apply the [inducing surjection theorem](completely-baire-inducing.md). $\blacksquare$
