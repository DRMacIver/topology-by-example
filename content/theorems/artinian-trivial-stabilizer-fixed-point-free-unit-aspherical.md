---
name: Asphericity of Artinian H-spaces under a fixed-point-free symmetry
kind: implication
hypotheses: [artinian, h-space, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property]
conclusion: aspherical
status: lean
lean: TopologyByExample.ArtinianSpace.aspherical_of_moving
---
## Statement

An [Artinian](../properties/artinian.md) [H-space](../properties/h-space.md)
with a [trivial point stabilizer](../properties/nontrivial-point-stabilizers.md)
and a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md)
is [aspherical](../properties/aspherical.md).

## Proof

The space is [Alexandrov](artinian-implies-alexandrov.md)
and therefore [locally path connected](alexandrov-implies-locally-path-connected.md).
It has a [weakly contractible path component](artinian-h-space-weakly-contractible-component.md).
All path components are [homeomorphic](trivial-stabilizer-fixed-point-free-components.md),
so the [positive homotopy groups vanish](weakly-contractible-path-component-homotopy-groups.md)
at every point. $\blacksquare$
