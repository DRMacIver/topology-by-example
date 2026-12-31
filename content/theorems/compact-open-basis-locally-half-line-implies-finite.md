---
name: Spaces with a compact open basis and local half-line charts are finite
kind: implication
hypotheses: [compact-open-basis, locally-half-line]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_prespectral_of_locallyHalfLine
---
## Statement

Every space that [has a basis of compact open sets](../properties/compact-open-basis.md) and is [locally a Euclidean half-line](../properties/locally-half-line.md) is [finite](../properties/finite.md).

## Proof

Such a space is [empty](compact-open-basis-locally-half-line-implies-empty.md), and therefore finite. $\blacksquare$
