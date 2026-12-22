---
name: Keeping one closed point over a space with a generic or focal point
kind: general
concerns:
  properties: [artinian, t0, has-generic-point, has-focal-point, has-isolated-point,
    has-closed-point, has-cut-point, collectionwise-hausdorff, pseudonormal,
    van-douwen-d-space, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.endpoint_tests
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) over
an [Artinian](../properties/artinian.md) [T₀](../properties/t0.md)
space $X$ with a [generic](../properties/has-generic-point.md) or
a [focal point](../properties/has-focal-point.md). Say that a point
of $X$ is retained if its fibre is a singleton. Suppose exactly
one closed point $d$ is retained, and either all isolated points
are retained or none are.

Then $Y$ has exactly one closed point, is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
It has an isolated point exactly when the isolated points were
retained. Moreover,

* [pseudonormality](../properties/pseudonormal.md) of $Y$ and the
  [D-space property](../properties/van-douwen-d-space.md) of $Y$
  are each equivalent to $X$ having a focal point,
* $Y$ has a [cut point](../properties/has-cut-point.md) exactly
  when $X$ has a cut point and either $X$ has a focal point or
  the isolated points were retained.

## Proof

The [endpoints](indiscrete-fibres-closed-isolated.md) of each kind
in $Y$ correspond exactly to the retained points of that kind.
There is at least one isolated point in $X$ since a minimal
nonempty open set in an Artinian T₀ space is a singleton.
The unique closed point in $Y$ is fixed by every homeomorphism
and gives [collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md).

By the [closed discrete kernel test](indiscrete-fibres-closed-kernels.md)
the D-space property is equivalent to every point specialising
to $d$. Only $d$ can be focal, since it is closed. If it is focal,
every pair has a common specialisation and the
[pseudonormality test](indiscrete-fibres-pseudonormal.md) applies.
Otherwise choose $x$ not specialising to $d$. Now $X$ has a
generic point, so $x,d$ share a generisation. Their closures are
disjoint and the one at $d$ is a retained singleton. The same
test rules out pseudonormality.

In the presence of a focal point only $d$ can be a cut point,
since deleting any other point leaves a space with a focal point.
Likewise in the generic case only the generic point can be a cut
point. It is isolated since it belongs to every nonempty open set
including an open singleton. Apply the
[cut point test](indiscrete-fibres-cut-point.md). $\blacksquare$
