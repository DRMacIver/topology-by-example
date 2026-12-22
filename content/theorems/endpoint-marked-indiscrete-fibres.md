---
name: Retaining all isolated points or all closed points with indiscrete fibres
kind: general
concerns:
  properties: [finite, t0, connected, discrete, has-isolated-point, has-closed-point,
    has-cut-point, homeomorphism-fixed-point-property, abelian-homeomorphism-group, rigid,
    collectionwise-hausdorff, locally-injectively-path-connected, van-douwen-d-space,
    has-focal-point, has-generic-point, pseudonormal]
status: lean
lean: TopologyByExample.MarkedFibres.realize_ends
---
## Statement

Let $X$ be a non-discrete [connected](../properties/connected.md)
[finite](../properties/finite.md) [T₀](../properties/t0.md)
space without a [cut point](../properties/has-cut-point.md).
For any cardinal $\kappa\geq 3$ one can choose a space $Y$ with
Kolmogorov quotient homeomorphic to $X$ in either of two ways.

1. Retaining the isolated points gives $Y$ an isolated point and no
   closed point. The space is
   [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
   and fails both the [D-space condition](../properties/van-douwen-d-space.md) and
   [local injective path connectedness](../properties/locally-injectively-path-connected.md).
   It is [pseudonormal](../properties/pseudonormal.md) for uncountable $\kappa$.
2. Retaining the closed points gives $Y$ a closed point and no isolated
   point. It is a D-space. It is collectionwise Hausdorff exactly when $X$
   is. It is locally injectively path connected exactly when
   $\kappa\geq\mathfrak c$.

In both cases $|Y|\geq\kappa$, with equality for infinite $\kappa$ and
$Y$ finite for finite $\kappa$. It has no cut point and its homeomorphism
group is [nonabelian](../properties/abelian-homeomorphism-group.md).
The [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
of $Y$ implies the same property of $X$. It holds in $Y$ if $X$ is
[rigid](../properties/rigid.md), or if $X$ has a
[generic point](../properties/has-generic-point.md) in the first case or a
[focal point](../properties/has-focal-point.md) in the second.

## Proof

There are both isolated and closed points by finiteness and the
T₀ condition. No point is both, since it would be a clopen singleton
in a nontrivial connected space. Use
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size one
over the retained points and size $\kappa$ elsewhere. A fibre of size
$\kappa$ occurs, giving the claimed size and noncommuting transpositions.
The [isolated and closed point criteria](indiscrete-fibres-closed-isolated.md)
and [cut point criterion](indiscrete-fibres-cut-point.md) now apply.

Each point of $X$ specialises to a closed point, so the
[D-space criterion](indiscrete-fibres-closed-kernels.md) holds exactly
in the second case. The
[criterion for collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md)
is vacuous in the first case and agrees with that of $X$ in the second.
In the first case every nonempty closed set contains a fibre of size
$\kappa$ over a closed point, giving pseudonormality for uncountable
$\kappa$. The [local path criterion](indiscrete-fibres-local-injective-paths.md)
requires fibres over isolated points to have size at least $\mathfrak c$,
since none of those points is closed.

Every homeomorphism of $X$ preserves the fibre sizes. Hence the
[fixed-point criterion](indiscrete-fibres-fixed-points.md) requires
each such homeomorphism to fix a retained point. This certainly holds
if $X$ is rigid. A generic point must be the only isolated point,
since it belongs to every nonempty open set. Dually a focal point is
the only closed point. These give fixed points in the respective cases.
$\blacksquare$
