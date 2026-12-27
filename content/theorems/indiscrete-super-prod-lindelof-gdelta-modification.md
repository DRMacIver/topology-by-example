---
name: Lindelöf $G_\delta$ modifications and the double-power-continuum indiscrete product
kind: transfer
operator: indiscrete-super-prod
rule: iff-all
property: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.prod_indiscrete_iff
---
## Statement

A space $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md)
if and only if its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) does.

## Proof

Projection onto $X$ is surjective since the indiscrete factor
is nonempty. Every open set in the product is a preimage under
this projection since the second factor is indiscrete.
Apply the [inducing surjection theorem](lindelof-gdelta-modification-induced.md). $\blacksquare$
