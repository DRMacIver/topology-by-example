---
name: Nonempty normal Artinian spaces admit homotopy units
kind: implication
hypotheses: [artinian, normal, ~empty-space-property]
conclusion: h-space
status: lean
lean: TopologyByExample.ArtinianSpace.unit_of_normal
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[normal](../properties/normal.md) [Artinian space](../properties/artinian.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

Choose a point $x$. The space is [Alexandrov](artinian-implies-alexandrov.md)
and hence a [P-space](alexandrov-implies-p-space.md). By normality
the component of $x$ is [ultraconnected](normal-p-space-ultraconnected-components.md).
It is also [Artinian](subspace-artinian.md), so it
[contracts fixing $x$](artinian-ultraconnected-pointed-contractions.md).
It is clopen because an Alexandrov space is
[locally path connected](alexandrov-implies-locally-path-connected.md).
The [clopen extension](clopen-pointed-contraction-h-space.md)
gives the result. $\blacksquare$
