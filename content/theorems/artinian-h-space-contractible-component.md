---
name: Characterising Artinian H-spaces by their components
kind: general
concerns: {properties: [artinian, h-space, contractible]}
status: lean
lean: TopologyByExample.ArtinianSpace.unit_iff_contractible_component
---
## Statement

An [Artinian space](../properties/artinian.md) admits an
[H-space structure](../properties/h-space.md) if and only if
some path component is [contractible](../properties/contractible.md).

## Proof

The path component of a homotopy unit inherits the H-space structure.
The product of this component with itself is path connected and
its image under multiplication contains the unit. The unit homotopies
also remain in the component since they trace paths. The component is
[Artinian](subspace-artinian.md) and thus
[contractible](artinian-connected-h-space-implies-contractible.md).

Conversely, a contractible path component admits a contraction fixing
some $e$ by the [construction for contractible Artinian spaces](artinian-contractible-implies-h-space.md).
Indeed the pointed contraction on the Kolmogorov quotient lifts by
choosing a section through $e$ and deforming the identity to the
section after projection, which moves each point only to an
indistinguishable one. Path components are clopen since the space
is [Alexandrov](artinian-implies-alexandrov.md) and hence
[locally path connected](alexandrov-implies-locally-path-connected.md).
The [clopen extension](clopen-pointed-contraction-h-space.md) now
gives an H-space structure on the whole space. $\blacksquare$
