---
name: Prescribing isolated points, closed points and stabilizers over a rigid finite quotient
kind: general
concerns:
  properties: [rigid, finite, t0, at-least-four-points, has-isolated-point, has-closed-point,
    collectionwise-hausdorff, van-douwen-d-space, nontrivial-point-stabilizers, has-cut-point,
    abelian-homeomorphism-group, homeomorphism-fixed-point-property, pseudonormal,
    locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.Frame.realize
---
## Statement

Let $X$ be a [finite](../properties/finite.md), [rigid](../properties/rigid.md)
[T₀](../properties/t0.md) space without clopen singletons. Suppose it has
three distinct isolated points $a,u,v$, three distinct closed points
$b,c,t$, a point $w$ neither isolated nor closed, and a point specialising
to both $b$ and $c$. Assume either that $X$ has no cut point or that
$a$ and $b$ are both cut points.

Choose a cardinal $\kappa\ge 2$ and specify which of the following
properties are to hold.

* $A$ means there is an [isolated point](../properties/has-isolated-point.md).
* $B$ means there is a [closed point](../properties/has-closed-point.md).
* $H$ means [collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md).
* $D$ means the [D-space property](../properties/van-douwen-d-space.md).
* $S$ means all [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md).

Require $D\Rightarrow B\land\neg H$, $\neg H\Rightarrow B$ and, if
$S$ fails, $\kappa=2$ and $A\land B\land\neg H$. If $X$ has a
[cut point](../properties/has-cut-point.md), require $A\lor B$.

Then there exists a non-T₀ space $Y$ with Kolmogorov quotient $X$,
the five prescribed properties or their negations, and a cut point
exactly when $X$ has one. It has at least four points and is finite
exactly when $\kappa$ is finite, with $|Y|=\kappa$ otherwise.

The space $Y$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
Its homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
exactly when $\kappa=2$. It is [pseudonormal](../properties/pseudonormal.md)
exactly when $\kappa$ is uncountable and $B$ fails, and
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
exactly when $\kappa\ge\mathfrak c$ and $A$ fails.

## Proof

Mark the points to be retained as singletons. If $S$ holds, mark $w$,
also $a$ when $A$ holds, $b$ when $B$ holds, $c$ when $H$ fails,
and every closed point when $D$ holds. Thus $u,v$ are unmarked.
If $S$ fails, mark all points except one, omitting $w$ when $D$
holds and $t$ otherwise.

Put [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of size $\kappa$ at the unmarked points. At least one such fibre
exists, giving the cardinal assertions since $X$ is finite and
has at least four points. Rigidity makes the
[homeomorphisms](indiscrete-fibres-fixed-points.md) exactly the
independent permutations of the fibres. At least one singleton
fibre gives a common fixed point. The tests for
[commutativity](indiscrete-fibres-abelian.md) and
[stabilizers](indiscrete-fibres-trivial-stabilizer.md)
give the assertions about the group.

The [isolated and closed points](indiscrete-fibres-closed-isolated.md)
are exactly those retained as singletons. Whenever a
[cut point](indiscrete-fibres-cut-point.md) is required,
at least one of $a,b$ is marked. All closed points are marked
exactly when $D$ holds, which is the
[closed kernel criterion](indiscrete-fibres-closed-kernels.md)
for a finite quotient. If $H$ holds at most one closed point is
marked. Otherwise the two marked points $b,c$ have a common
generisation, precluding [separation](indiscrete-fibres-collectionwise-hausdorff.md).

If $B$ holds or $\kappa$ is countable, the fibre over $b$ is
countable and cannot be separated from the closed fibre over $c$.
Otherwise every nonempty closed set contains an uncountable fibre
over a closed point, so pseudonormality holds. Finally none of
the isolated points of $X$ is closed, so the
[local path criterion](indiscrete-fibres-local-injective-paths.md)
requires all their fibres to have size at least $\mathfrak c$.
This is equivalent to $\kappa\ge\mathfrak c$ and the failure of $A$.
$\blacksquare$
