---
name: Retaining a comparable pair of points in a finite space with indiscrete fibres
kind: general
concerns:
  properties: [finite, t0, discrete, has-isolated-point, has-closed-point, has-focal-point,
    has-cut-point, homeomorphism-fixed-point-property, abelian-homeomorphism-group,
    collectionwise-hausdorff, pseudonormal, locally-injectively-path-connected, van-douwen-d-space]
status: lean
lean: TopologyByExample.MarkedFibres.realize_strict
---
## Statement

Let $X$ be a non-discrete [finite](../properties/finite.md)
[T₀](../properties/t0.md) space with neither a
[focal point](../properties/has-focal-point.md) nor a
[cut point](../properties/has-cut-point.md). Choose a cardinal
$\kappa\geq 3$. Independently choose whether to retain an isolated
point and whether to retain a closed point.

All the conclusions of the
[construction with selected isolated and closed points](marked-indiscrete-fibres.md)
hold, even for disconnected $X$. Moreover, the space $Y$ can be chosen so that

* it fails the [D-space condition](../properties/van-douwen-d-space.md),
* it is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
  exactly when $\kappa\geq\mathfrak c$ and no isolated point was retained,
* if $X$ fails to be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
  and a closed point was retained, then $Y$ fails to be
  [pseudonormal](../properties/pseudonormal.md).

## Proof

Write $x\leadsto y$ when $y$ lies in the closure of $\{x\}$.
The finite T₀ space $X$ contains a strict specialisation, since otherwise
it would be T₁ and hence discrete. Extend that pair in the finite
specialisation order to distinct points $a\leadsto b$ with $a$ isolated
and $b$ closed. There is another closed point $c\ne b$, since some
point does not specialise to $b$ and its closure contains a closed point.

If $X$ fails to be collectionwise Hausdorff, choose the three points
so that also $a\leadsto c$. Indeed, the
[criterion for collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md)
applied with singleton fibres gives distinct closed points $b,c$ with a
common generisation. Take an isolated generisation $a$ of that point.

Retain the chosen members of $a,b$ as singleton fibres and use fibres of
size $\kappa$ elsewhere. The first point is not closed and the second is
not isolated, so the same arguments as in the
[connected case](marked-indiscrete-fibres.md) apply. In particular the
unmarked point $c$ gives a fibre of full size. The
[cut point criterion](indiscrete-fibres-cut-point.md) rules out cut points.

The only specialisation of $c$ is $c$ itself. Its fibre has more than
one point, violating the [D-space criterion](indiscrete-fibres-closed-kernels.md).
If the fibre over $a$ has size less than $\mathfrak c$, the
[local path criterion](indiscrete-fibres-local-injective-paths.md) fails
because $a$ is not closed. This proves the converse on local injective
path connectedness. Finally, when $a\leadsto c$ and $b$ is retained,
the fibres over $b,c$ are disjoint closed sets, one a singleton, and
every neighbourhood of either contains the fibre over $a$.
$\blacksquare$
