---
name: Trivial first homology excludes torsion on a closed three-manifold
kind: general
concerns: {properties: [compact, t2, connected, locally-n-euclidean, trivial-first-homology, torsion-free-homology]}
status: lean
lean: TopologyByExample.PL.torsionFree_of_three
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md)
[Hausdorff](../properties/t2.md) space
[locally homeomorphic to $\mathbb R^3$](../properties/locally-n-euclidean.md).
If [$H_1(X;\mathbb Z)=0$](../properties/trivial-first-homology.md),
then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The space has a [CW structure](closed-three-manifold-cw.md), so it is
[path connected](cw-complex-connected-implies-path-connected.md).
Thus $H_0(X;\mathbb Z)\cong\mathbb Z$. In degree one the group
vanishes by hypothesis, and in degree two it is
[torsion-free by the coefficient argument one degree below the top](manifold-one-below-top.md).

For every prime $p$, [vanishing above the dimension](manifold-homology-dimension.md)
gives $H_{j+1}(X;\mathbb F_p)=0$ for $j\ge3$. In the long exact
coefficient sequence this group precedes multiplication by $p$ on
$H_j(X;\mathbb Z)$, which is therefore injective. An element of
finite order greater than one would have a multiple of prime order.
$\blacksquare$
