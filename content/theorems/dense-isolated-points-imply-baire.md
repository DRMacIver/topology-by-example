---
name: Spaces with a dense set of isolated points are Baire
kind: implication
hypotheses: [dense-isolated-points]
conclusion: baire
status: lean
lean: TopologyByExample.DenseIsolatedPoints.baire
---
## Statement

Every space with a [dense set of isolated points](../properties/dense-isolated-points.md)
is a [Baire space](../properties/baire.md).

## Proof

A dense set meets each open singleton. Thus the intersection of any sequence
of dense open sets contains all the isolated points, so is dense. $\blacksquare$
