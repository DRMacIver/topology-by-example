---
name: Finite generation of total homology passes to retracts
kind: general
concerns:
  properties: [finitely-generated-homology]
status: lean
lean: TopologyByExample.fgHomology_of_retract
---
## Statement

Every retract of a space with
[finitely generated total homology](../properties/finitely-generated-homology.md)
has finitely generated total homology.

## Proof

The retraction induces surjections on integral homology in every
degree, with right inverses induced by the inclusion. Thus finite
generation in each degree and vanishing in all sufficiently high
degrees pass to the retract. $\blacksquare$
