---
name: Choosing the sizes of closed and isolated fibres independently
kind: general
concerns:
  properties: [finite, t0, cardinality-at-most-c, has-isolated-point, has-closed-point,
    collectionwise-hausdorff, van-douwen-d-space, nontrivial-point-stabilizers, has-cut-point,
    abelian-homeomorphism-group, homeomorphism-fixed-point-property, pseudonormal,
    locally-injectively-path-connected]
status: lean
lean: TopologyByExample.MarkedFibres.Sites.realize
---
## Statement

Let $X$ be a finite [T₀ space](../properties/t0.md). Mark the points of
a subset $P$ and choose a second subset $Q$ meeting $X\setminus P$.
Suppose the following hold.

* Some nonclosed [isolated point](../properties/has-isolated-point.md)
  $a$ lies outside $Q$. If any isolated point is marked, take $a$ marked.
* Two distinct [closed points](../properties/has-closed-point.md) $b,c$
  share a generisation, with $b$ outside $Q$. If any closed point is
  marked, take $b$ marked.

Suppose also that either $X$ is rigid and $P$ is nonempty, or a
homeomorphism preserves $P$ and $Q$ and moves every marked point.

For every infinite cardinal $\kappa$ there is a non-T₀ space $Y$ of
size $\kappa$ with Kolmogorov quotient $X$ satisfying the following.

* Its homeomorphism group is [nonabelian](../properties/abelian-homeomorphism-group.md),
  and all [point stabilizers are nontrivial](../properties/nontrivial-point-stabilizers.md).
  Every homeomorphism has a [fixed point](../properties/homeomorphism-fixed-point-property.md)
  in the rigid case. In the second case some homeomorphism has none.
* $Y$ has an isolated, closed or [cut point](../properties/has-cut-point.md)
  exactly when $X$ has a marked point of the corresponding kind.
* $Y$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  exactly when no two distinct marked closed points share a generisation.
  It is a [D-space](../properties/van-douwen-d-space.md) exactly when
  every closed point is marked.

Two further choices are independent. Each property may be made to
fail. It may also be made to hold under the indicated condition.

* [Pseudonormality](../properties/pseudonormal.md) may be imposed if
  $\kappa$ is uncountable and no closed point is marked.
* [Local injective path connectedness](../properties/locally-injectively-path-connected.md)
  may be imposed if $\kappa\ge\mathfrak c$ and no isolated point is marked.

## Proof

Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of
size one over $P$, size $\kappa$ over $Q\setminus P$ and size two
elsewhere. For pseudonormality enlarge all unmarked closed fibres
to size $\kappa$. For local injective path connectedness do the same
at unmarked isolated points.

A fibre of size $\kappa$ ensures the desired cardinality. Permutations
within it give noncommuting homeomorphisms and a nonidentity one
fixing any specified point. Rigidity forces all singleton fibres
to be fixed. In the second case the given motion preserves all sizes
and [lifts without fixed points](indiscrete-fibres-fixed-points.md).

The [endpoints](indiscrete-fibres-closed-isolated.md),
[cut points](indiscrete-fibres-cut-point.md),
[collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md)
and [closed discrete kernels](indiscrete-fibres-closed-kernels.md)
depend only on which fibres are singletons.

If every closed fibre is uncountable, every nonempty closed set is
uncountable. Otherwise the fibre at $b$ is countable and cannot be
separated from the one at $c$, so [pseudonormality fails](indiscrete-fibres-pseudonormal.md).
The [local path criterion](indiscrete-fibres-local-injective-paths.md)
holds if all isolated fibres have size at least $\mathfrak c$.
Otherwise the fibre at $a$ violates it. The two tests are independent
because $a$ is nonclosed and $b$ is nonisolated. $\blacksquare$
