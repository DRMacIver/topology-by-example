---
name: An infinite fibre at the third point of a closed triple
kind: general
concerns: {properties: [artinian, t0, connected, finite, has-closed-point, has-isolated-point, has-cut-point, collectionwise-hausdorff, pseudonormal, van-douwen-d-space, locally-injectively-path-connected, abelian-homeomorphism-group, torsion-homeomorphism-group, nontrivial-point-stabilizers, homeomorphism-fixed-point-property, finitely-many-open-sets, second-countable, weight-at-most-c, locally-countable, locally-finite]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.large_triple
---
## Statement

Let $X$ satisfy the hypotheses of the
[finite construction](indiscrete-fibres-finite-closed-triple.md).
Given an infinite cardinal $\kappa$, prescribe whether the new
space has an isolated point and whether it is
[locally injectively path connected](../properties/locally-injectively-path-connected.md).
The latter requires no isolated point and $\kappa\ge\mathfrak c$.

There is a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $X$ satisfying both choices. It has cardinality
$\max(|X|,\kappa)$ and the basis and local size bounds of the
[construction with exceptional fibres](infinite-marked-indiscrete-fibres.md).
It has a closed point and fails collectionwise Hausdorffness,
pseudonormality and the D-space condition. If $X$ has no cut
point, neither does $Y$. If $X$ has a nonclosed isolated cut point
and $Y$ has isolated points, $Y$ has a cut point.

All point stabilizers are nontrivial and every homeomorphism has a
fixed point. The group is nonabelian and contains an element of
infinite order.

## Proof

Keep the finite exceptional set $E$ from the
[finite construction](indiscrete-fibres-finite-closed-triple.md).
Use singleton fibres off $E$ and fibres of size $\kappa$ on $E$,
except that isolated points in $E$ get doubletons when local
injective path connectedness is to fail. The third closed point
is not isolated and still has a fibre of size $\kappa$. This gives
the size bounds and the
[infinite-order and noncommuting actions](indiscrete-fibres-infinite-actions.md).
The remaining group and separation arguments are unchanged, since
$E$ is still the set of points with nonsingleton fibres.

Each point of $X$ has an isolated generisation and no singleton
is clopen. Hence the [local injective path criterion](indiscrete-fibres-local-injective-paths.md)
requires precisely that all isolated points have fibres of size
at least $\mathfrak c$. $\blacksquare$
