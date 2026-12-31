---
name: 'The Kolmogorov quotient of a $\Delta$-space is a $\Delta$-space'
kind: transfer
operator: kolmogorov-quotient
rule: all-implies
property: delta-set-space
status: lean
lean: TopologyByExample.DeltaSetSpace.kolmogorov
lean_proof: "@TopologyByExample.DeltaSetSpace.kolmogorov X t h1"
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a
[$\Delta$-space](../properties/delta-set-space.md) is a $\Delta$-space.

## Proof

Choose one representative of each class. This gives a continuous
injection from the quotient into the original space, since every
open set in the original space is a union of classes. The images
of a decreasing sequence of sets with empty intersection still have
empty intersection. Expand the images to open sets with empty
intersection, then take preimages under the injection. $\blacksquare$
