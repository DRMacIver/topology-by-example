---
name: Doubling a closed point of an infinite rigid Artinian space
kind: general
concerns:
  properties: [artinian, has-cut-point, t0, rigid, finite, nontrivial-point-stabilizers,
    has-isolated-point, has-closed-point, van-douwen-d-space, collectionwise-hausdorff,
    homeomorphism-fixed-point-property, abelian-homeomorphism-group, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.double_closed
---
## Statement

Let $X$ be an infinite [rigid](../properties/rigid.md)
[Artinian](../properties/artinian.md) [T₀](../properties/t0.md)
space with a closed point $d$. Suppose each pair of distinct closed
points with a common generisation includes $d$.

There exists a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$, a finite abelian homeomorphism group, the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
and a [trivial point stabilizer](../properties/nontrivial-point-stabilizers.md).
It has an isolated point and is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
It fails to be a [D-space](../properties/van-douwen-d-space.md)
and has a closed point exactly when $X$ has one other than $d$.
The cardinality, basis, local size, pseudonormality, local injective
path and cut point conclusions for
[finitely many nontrivial fibres](sparse-marked-indiscrete-fibres.md)
hold. More precisely $Y$ has a [cut point](../properties/has-cut-point.md)
exactly when $X$ has a cut point other than $d$.

## Proof

Use a [single doubled point](single-doubleton-indiscrete-fibres.md)
at $d$. Rigidity ensures the only nonidentity symmetry exchanges
the two points over $d$, giving all the assertions about symmetries.

Choose a nonclosed point and an isolated generisation of it. The
latter cannot be $d$, so it remains isolated. The
[closed points](indiscrete-fibres-closed-isolated.md) lie precisely
over the other closed points of $X$. No two of those share a
generisation, giving
[collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md).
Since the only specialisation of $d$ is $d$ itself and its fibre
is not a singleton, the [closed discrete kernel
criterion](indiscrete-fibres-closed-kernels.md) fails.
The [cut point test](indiscrete-fibres-cut-point.md) retains precisely
the cut points with singleton fibres. $\blacksquare$
