---
name: 'Locally countable refinements of a development'
kind: implication
hypotheses: [developable, para-lindelof]
conclusion: sigma-locally-countable-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.of_developable
---
## Statement

A [developable](../properties/developable.md)
[para-Lindelöf space](../properties/para-lindelof.md) has a
[σ-locally countable base](../properties/sigma-locally-countable-base.md).

## Proof

Take a locally countable open cover refining each cover of a
development. Their union is a base. For each point and each
neighbourhood, the stage of the development at which the star of
the point lies inside that neighbourhood still has this property
after refinement. $\blacksquare$
