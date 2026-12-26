---
name: 'Every Baire space is Volterra'
kind: implication
hypotheses: [baire]
conclusion: volterra
status: lean
lean: TopologyByExample.VolterraSpace.of_baire
---
## Statement

Every [Baire space](../properties/baire.md) is
[Volterra](../properties/volterra.md).

## Proof

Each open set in a representation of a dense $G_\delta$ set as a
countable intersection of open sets is dense. Two such representations
together give a countable family of dense open sets, whose intersection
is dense by the Baire property. $\blacksquare$
