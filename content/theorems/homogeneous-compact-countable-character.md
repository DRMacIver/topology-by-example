---
name: Homogeneity and compact sets of countable character
kind: implication
hypotheses: [homogeneous, has-compact-set-of-countable-character]
conclusion: pointwise-countable-type
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.pointwise
---
## Statement

A [homogeneous](../properties/homogeneous.md) space with a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
is [of pointwise countable type](../properties/pointwise-countable-type.md).

## Proof

Choose $x$ in such a compact set $K$. For any prescribed point $y$,
take a homeomorphism carrying $x$ to $y$. The image of $K$ is compact
and contains $y$. The images of a countable outer base at $K$ form
a countable outer base at its image. $\blacksquare$
