---
name: A fixed point without closed points or pseudonormality
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-generic-point, has-focal-point,
    has-closed-point, has-isolated-point, has-cut-point, pseudonormal, locally-finite,
    locally-countable, second-countable, weight-at-most-c, finitely-many-open-sets,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers,
    abelian-homeomorphism-group, torsion-homeomorphism-group, locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.middle_large
---
## Statement

Let $X$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space with a generic point and a
closed point but no focal point. Fix an infinite cardinal
$\kappa$. Prescribe whether to retain isolated points and
whether the result should be
[locally injectively path connected](../properties/locally-injectively-path-connected.md).
The latter requires retaining no isolated points and
$\kappa\ge\mathfrak c$.

There is a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$ meeting these prescriptions and the
[conclusions for one retained nonisolated point](indiscrete-fibres-retain-middle.md).
It fails [pseudonormality](../properties/pseudonormal.md).
It has a cut point precisely when $X$ has one and the isolated
points are retained. Its size is $\max(|X|,\kappa)$ and it has
the basis and local size bounds of the
[infinite fibre construction](infinite-marked-indiscrete-fibres.md).
Its homeomorphism group is nonabelian with an element of infinite order.

## Proof

The generic point belongs to every nonempty open set, so $X$ is
connected. Retain one point that is neither isolated nor closed. Use doubletons
on all closed points. On isolated points use singletons if they are
to be retained, fibres of size $\kappa$ if local injective path
connectedness is required, and doubletons otherwise. All remaining
fibres have size $\kappa$, which occurs since
[only finitely many points are isolated or closed](infinite-marked-indiscrete-fibres.md).
The [size and symmetry arguments](indiscrete-fibres-retain-one-large.md)
and the [local injective path criterion](indiscrete-fibres-local-injective-paths.md)
apply as before.

For a closed point $d$, some point $x$ does not specialise to $d$.
The closures of $x,d$ are disjoint, but they share a generisation.
Since the fibre over $d$ is countable, the
[pseudonormality criterion](indiscrete-fibres-pseudonormal.md) fails.
Finally, only the generic point can cut $X$, since it remains
generic on deleting any other point. It is isolated, giving the
claim by the [cut point test](indiscrete-fibres-cut-point.md).
$\blacksquare$
