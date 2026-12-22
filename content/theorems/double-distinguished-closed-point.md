---
name: Doubling one distinguished closed point of a rigid space
kind: general
concerns:
  properties: [finite, t0, at-least-four-points, rigid, has-isolated-point, has-closed-point,
    collectionwise-hausdorff, van-douwen-d-space, nontrivial-point-stabilizers, has-cut-point,
    abelian-homeomorphism-group, homeomorphism-fixed-point-property, pseudonormal,
    locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.exceptional
---
## Statement

Let $X$ be a finite [rigid](../properties/rigid.md) [T₀ space](../properties/t0.md)
with at least four points and a nonclosed [isolated point](../properties/has-isolated-point.md).
Suppose there is at least one pair of distinct [closed points](../properties/has-closed-point.md)
sharing a generisation and that one closed point $b$ belongs to every such pair.

Then there is a finite non-T₀ space $Y$ with at least four points and
Kolmogorov quotient $X$ with the following properties.

* $Y$ has an isolated point and a closed point. It is
  [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  and fails to be a [D-space](../properties/van-douwen-d-space.md).
* Its homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md).
  Every homeomorphism has a [fixed point](../properties/homeomorphism-fixed-point-property.md)
  and some point has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md).
* $Y$ has a [cut point](../properties/has-cut-point.md) exactly when $X$ has one other than $b$.
* $Y$ is neither [pseudonormal](../properties/pseudonormal.md)
  nor [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Replace $b$ with an [indiscrete pair](indiscrete-fibres-prescribed-sizes.md)
and give every other point a singleton fibre. The two copies can be
exchanged. Rigidity forces every homeomorphism to preserve each fibre,
so the exchange is the only nonidentity homeomorphism. In particular,
either copy of $b$ has [trivial stabilizer](indiscrete-fibres-trivial-stabilizer.md).

The nonclosed isolated point and a closed point sharing a generisation
with $b$ [retain their respective properties](indiscrete-fibres-closed-isolated.md).
No two distinct closed points outside $b$ share a generisation,
giving [collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md).
The closed doubleton obstructs [closed discrete kernels](indiscrete-fibres-closed-kernels.md).
The [cut points](indiscrete-fibres-cut-point.md) are exactly those
over cut points with singleton fibres.

The two closed fibres sharing a generisation cannot be separated by
disjoint open sets. Both are finite, so [pseudonormality fails](indiscrete-fibres-pseudonormal.md).
The singleton over the nonclosed isolated point violates the
[local path criterion](indiscrete-fibres-local-injective-paths.md).
$\blacksquare$
