---
name: Abelian fundamental groups in dimension at most one under a fixed-point-free symmetry
kind: implication
hypotheses: [artinian, dim-at-most-one, aspherical, euler-characteristic-zero, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.ArtinianSpace.abelian_of_moving
---
## Statement

Let $X$ be an [aspherical](../properties/aspherical.md)
[Artinian space](../properties/artinian.md) of
[covering dimension at most one](../properties/dim-at-most-one.md)
with [Euler characteristic zero](../properties/euler-characteristic-zero.md).
If a point has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and $X$ admits a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md),
then its [fundamental groups are abelian](../properties/abelian-fundamental-group.md).

## Proof

Artinian spaces are [Alexandrov](artinian-implies-alexandrov.md)
and therefore [locally path connected](alexandrov-implies-locally-path-connected.md).
Each path component is clopen and has
[vanishing Euler characteristic](trivial-stabilizer-fixed-point-free-euler-components.md).
It is [Artinian](subspace-artinian.md), and asphericity passes to it.
The dimension bound passes to it too, since one can extend any open
cover of the component by its complement, refine on $X$, and restrict
back to the component. Apply the
[path connected case](artinian-dimension-one-aspherical-euler-zero-abelian.md)
there. This computes the fundamental group in $X$ at any of its points.
$\blacksquare$
