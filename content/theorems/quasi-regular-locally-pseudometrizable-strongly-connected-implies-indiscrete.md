---
name: 'Strongly connected quasi-regular locally pseudometrizable spaces are indiscrete'
kind: implication
hypotheses: [locally-pseudometrizable, quasi-regular, strongly-connected]
conclusion: indiscrete
status: lean
lean: TopologyByExample.HalfLineBridges.Functions.indiscrete_metric
---
## Statement

A [locally pseudometrizable](../properties/locally-pseudometrizable.md),
[quasi-regular](../properties/quasi-regular.md) space that is
[strongly connected](../properties/strongly-connected.md) is
[indiscrete](../properties/indiscrete.md).

## Proof

Pseudometrizable neighbourhoods are completely regular. If a nonempty proper open set existed, it would
contain a [nonempty cozero set](quasi-regular-local-cozero-sets.md).
The defining function would be nonzero somewhere and zero outside
the open set, contradicting strong connectedness. $\blacksquare$
