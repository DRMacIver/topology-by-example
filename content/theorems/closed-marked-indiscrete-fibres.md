---
name: Retaining all closed points and one further isolated point with indiscrete fibres
kind: general
concerns:
  properties: [finite, t0, extremally-disconnected, has-isolated-point, has-closed-point,
    has-cut-point, homeomorphism-fixed-point-property, abelian-homeomorphism-group,
    collectionwise-hausdorff, locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.realize_closed_plus
---
## Statement

Let $X$ be a [finite](../properties/finite.md) [T₀](../properties/t0.md)
space that fails to be [extremally disconnected](../properties/extremally-disconnected.md).
For every cardinal $\kappa\geq 3$ there is a space $Y$ with Kolmogorov
quotient homeomorphic to $X$ such that

* $|Y|\geq\kappa$, with equality for infinite $\kappa$ and $Y$ finite for
  finite $\kappa$,
* $Y$ is not T₀, has both an isolated point and a closed point, and has a
  [cut point](../properties/has-cut-point.md) exactly when $X$ does,
* $Y$ is a [D-space](../properties/van-douwen-d-space.md),
* $Y$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  exactly when $X$ is collectionwise Hausdorff,
* $Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  and a [nonabelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
* $Y$ fails to be [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Two distinct isolated points of $X$ are non-closed. Indeed, take an
open $U$ whose closure is not open. Some $y\in\overline U$ has a
generisation $x\notin\overline U$, since the generisations of $y$
form its least open neighbourhood. This neighbourhood also meets $U$
at some $z$. In the finite specialisation order take isolated
generisations of $x,z$. The first is outside $U$, the second in $U$,
and both specialise to $y$. Neither is closed, since a closed isolated
point would be its own only specialisation and generisation.

Mark every closed point and one further isolated non-closed point $a$.
If there are cut points but no closed cut point, choose a cut point
as $a$. This is possible since
[every cut point is closed or isolated](marked-indiscrete-fibres.md).
Use [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) of size
one at the marked points and size $\kappa$ elsewhere. At least one of
the two points above remains unmarked, giving the asserted size and
two noncommuting transpositions. The quotient is $X$, while the
indistinguishable points in this fibre prevent $Y$ from being T₀.

The [description of isolated and closed points](indiscrete-fibres-closed-isolated.md)
and the [cut point criterion](indiscrete-fibres-cut-point.md) give the
point properties. Every point of $X$ specialises to a closed point by
finiteness. All closed points are marked, so the
[D-space criterion](indiscrete-fibres-closed-kernels.md) holds and the
[criterion for collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md)
is the same in both spaces. The point over $a$ is the unique isolated
non-closed point of $Y$, so all homeomorphisms fix it. Its singleton
fibre also violates the
[local path criterion](indiscrete-fibres-local-injective-paths.md).
$\blacksquare$
