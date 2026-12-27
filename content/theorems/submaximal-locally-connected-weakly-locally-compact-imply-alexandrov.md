---
name: 'Connected neighbourhoods inside compact sets in submaximal spaces'
kind: implication
hypotheses: [locally-connected, weakly-locally-compact, submaximal]
conclusion: alexandrov
status: lean
lean: TopologyByExample.SubmaximalSpace.alexandrov_of_weaklyLocallyCompact
---
## Statement

A [locally connected](../properties/locally-connected.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[submaximal](../properties/submaximal.md) space is
[Alexandrov](../properties/alexandrov.md).

## Proof

At each $x$, intersect a compact neighbourhood with the neighbourhood
$U$ from the [small loop argument](submaximal-implies-semilocally-simply-connected.md).
Take a connected open neighbourhood of $x$ inside this intersection.
It lies in a compact set, so every point in it specialises to $x$.
This gives a smallest open neighbourhood of $x$, which proves the claim. $\blacksquare$
