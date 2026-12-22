---
name: Retaining one closed point with finite fibres
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-generic-point, has-focal-point,
    has-isolated-point, has-closed-point, has-cut-point, collectionwise-hausdorff,
    pseudonormal, van-douwen-d-space, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, locally-injectively-path-connected, locally-finite,
    locally-countable, second-countable, weight-at-most-c, finitely-many-open-sets,
    rigid, abelian-homeomorphism-group, finite-homeomorphism-group,
    countable-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.endpoint_finite
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space with a closed point, a generic or
focal point, and a finite homeomorphism group. Fix an integer
$n\ge2$. Choose whether to retain all isolated points or none.

There exists a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$ and the
[conclusions for one retained closed point](indiscrete-fibres-retain-one-closed-point.md).
Its fibres have size $1$ or $n$. The fibres of size $n$ may be
chosen to occur over either a finite or a cofinite set, giving a
finite or an uncountable homeomorphism group respectively.

In both cases $Y$ has the same size and local size bounds as $X$,
has infinitely many open sets, and satisfies the
[basis bounds for finite fibres](bounded-marked-indiscrete-fibres.md).
It fails local injective path connectedness. All point stabilizers
are nontrivial. Its group is torsion, is nonabelian for $n\ge3$,
and is abelian for $n=2$ when $X$ is rigid.

## Proof

Retain a single closed point and make the prescribed choice at
isolated points. Connectedness makes these choices compatible.
Only finitely many points are isolated or closed. Among the rest
give two points fibres of size $n$, then either retain all remaining
points or give all of them fibres of size $n$. Any specified point
is fixed by a transposition in one of the two enlarged fibres.

Apply the size and group calculations for
[finitely many nontrivial fibres](sparse-marked-indiscrete-fibres.md)
or [finitely many singleton fibres](bounded-marked-indiscrete-fibres.md)
respectively. In particular, a power of each homeomorphism acts
within fibres, and raising this power to $n!$ gives the identity.
$\blacksquare$
