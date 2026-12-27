---
name: A closed set with only dense open neighbourhoods
kind: general
concerns:
  properties: [baire, gdelta-space]
status: lean
lean: TopologyByExample.CountableDeletion.not_gdelta_of_dense_neighbourhoods
---
## Statement

In a [Baire space](../properties/baire.md), a proper closed subset whose
every open neighbourhood is dense cannot be a $G_\delta$.

## Proof

Any expression of the given subset as a countable intersection of open
sets would express it as a countable intersection of dense open sets.
The Baire property would then make it dense, contradicting closedness
and properness. $\blacksquare$
