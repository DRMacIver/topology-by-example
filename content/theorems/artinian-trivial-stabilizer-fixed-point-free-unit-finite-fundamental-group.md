---
name: Finite fundamental groups of Artinian H-spaces under a fixed-point-free symmetry
kind: implication
hypotheses: [artinian, h-space, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.ArtinianSpace.finite_fundamental_of_moving
---
## Statement

An [Artinian](../properties/artinian.md) [H-space](../properties/h-space.md)
with a [trivial point stabilizer](../properties/nontrivial-point-stabilizers.md)
and a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The path components are open by
[local path connectedness](alexandrov-implies-locally-path-connected.md)
of [Alexandrov spaces](artinian-implies-alexandrov.md).
They are [homeomorphic](trivial-stabilizer-fixed-point-free-components.md),
and [one is weakly contractible](artinian-h-space-weakly-contractible-component.md).
Thus the [fundamental group is trivial](weakly-contractible-path-component-homotopy-groups.md)
at every point. $\blacksquare$
