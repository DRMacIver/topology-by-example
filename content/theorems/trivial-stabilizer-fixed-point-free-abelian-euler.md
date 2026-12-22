---
name: Vanishing Euler characteristic under a fixed-point-free symmetry with infinite abelian fundamental groups
kind: implication
hypotheses: [open-path-components, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property, aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, ~finite-fundamental-group]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.PointStabilizers.euler_of_abelian
---
## Statement

Suppose an [aspherical](../properties/aspherical.md) space with
[open path components](../properties/open-path-components.md) has
[finitely generated](../properties/finitely-generated-fundamental-group.md)
[abelian fundamental groups](../properties/abelian-fundamental-group.md),
at least one of which is [infinite](../properties/finite-fundamental-group.md).
If a point has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and some [homeomorphism has no fixed point](../properties/homeomorphism-fixed-point-property.md),
then the space has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

Take the path component of a point with infinite fundamental group.
It inherits all the homotopy groups at that point, since the spheres
and homotopies defining them are path connected. The
[connected case](aspherical-abelian-infinite-euler-zero.md)
gives vanishing Euler characteristic there. The
[path component criterion](trivial-stabilizer-fixed-point-free-euler-components.md)
gives the result for the whole space. $\blacksquare$
