---
name: "Homology of finite submaximal spaces"
kind: general
concerns: {properties: [finite, submaximal, aspherical, torsion-free-homology]}
status: lean
lean: TopologyByExample.SubmaximalSpace.finite_homology
---
## Statement

If $X$ is [finite](../properties/finite.md) and
[submaximal](../properties/submaximal.md), then each integral singular
homology group of $X$ is free abelian. Both integral and rational
homology vanish in degrees greater than one.

## Proof

The space is [$T_{1/2}$](submaximal-implies-t-half.md), hence
$T_0$. Its components are open and path connected because each
point has a least open neighbourhood, which contracts to that
point. Each component is [aspherical](submaximal-implies-aspherical.md)
with [free fundamental group](submaximal-free-fundamental-groups.md).

Choose a free basis in each component. The component and the bouquet
of circles on that basis have the same homology. Indeed their universal
covers are acyclic, by simple connectivity and asphericity. The
augmented singular chain complexes of the covers are free resolutions
of the trivial module over the same group ring, since each simplex
lifts uniquely after fixing a lift of one vertex. Passing to
coinvariants computes the homology of the original spaces, so the
comparison theorem for resolutions gives the assertion.

A bouquet has free integral homology in degrees zero and one, and
no higher homology over either coefficient ring. Taking direct sums
over the components proves the result. $\blacksquare$
